// Main JS: initialize DataTables and sample chart region
document.addEventListener('DOMContentLoaded', function () {
  // Initialize DataTables for any tables with class .datatable
  try {
    if (typeof $ !== 'undefined' && $.fn.dataTable) {
      $('.datatable').DataTable({
        responsive: true,
        pageLength: 10,
        processing: true,
        serverSide: true,
        ajax: {
          url: '/api/books',
          dataSrc: function(json) { return json.data; }
        },
        columns: [
          { data: 'title' },
          { data: 'author' },
          { data: 'isbn' },
          { data: 'available' },
          { data: null, render: function(data){
              return `<div class="text-end">
                <button class="btn btn-sm btn-outline-primary edit-btn" data-id="${data.id}" data-title="${data.title}" data-author="${data.author}" data-isbn="${data.isbn}" data-available="${data.available}">Edit</button>
                <form method="post" action="/books/${data.id}/delete" style="display:inline-block; margin-left:6px;">
                  <button class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete this book?')">Delete</button>
                </form>
              </div>`;
            }
          }
        ]
      });
    }
  } catch (e) {
    // ignore
  }

  // Example: initialize charts if canvas exists
  try {
    const ctx = document.getElementById('categoryChart');
    if (ctx) {
      new Chart(ctx, {
        type: 'pie',
        data: {
          labels: ['Fiction','Science','History'],
          datasets: [{ data: [12, 7, 5], backgroundColor: ['#0d6efd','#198754','#ffc107'] }]
        }
      });
    }
  } catch (e) {}
  // Edit button handler: populate modal
  $(document).on('click', '.edit-btn', function(){
    const btn = $(this);
    $('#edit_book_id').val(btn.data('id'));
    $('#edit_title').val(btn.data('title'));
    $('#edit_author').val(btn.data('author'));
    $('#edit_isbn').val(btn.data('isbn'));
    const copies = btn.data('available') ? btn.data('available').split('/')[1] : 1;
    $('#edit_copies').val(copies);
    var myModal = new bootstrap.Modal(document.getElementById('editModal'));
    myModal.show();
  });

  // Save edit: submit form to edit endpoint
  $('#saveEdit').on('click', function(e){
    e.preventDefault();
    const id = $('#edit_book_id').val();
    const form = $('#editForm');
    const action = `/books/${id}/edit`;
    form.attr('action', action);
    form.submit();
  });
});
