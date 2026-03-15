@import com.makara.jte.Task
@import java.util.List
@param List<Task> tasks

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Task Manager</title>
    <script src="https://unpkg.com/htmx.org@1.9.6"></script>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; }
        .htmx-indicator { display: none; }
        .htmx-request .htmx-indicator { display: inline; }
        .htmx-request.btn-content { display: none; }
    </style>
</head>

<body class="bg-slate-50 min-h-screen py-12 px-4">
<div class="max-w-2xl mx-auto">
    <header class="mb-8 flex justify-between items-end">
        <div>
            <h1 class="text-3xl font-bold text-slate-900 tracking-tight">My Tasks</h1>
            <p class="text-slate-500 mt-1">Stay organized and focused.</p>
        </div>

    </header>

    <div class="bg-white rounded-2xl shadow-sm border border-slate-200 p-6 mb-8 transition-all focus-within:ring-2 focus-within:ring-indigo-500/20">
        <form hx-post="/add-task"
              hx-target="#task-table-body"
              hx-swap="beforeend"
              hx-on::after-request="this.reset()"
              class="flex gap-3">
            <div class="relative flex-grow">
                <input type="text"
                       name="description"
                       required
                       placeholder="What needs to be done?"
                       class="w-full pl-4 pr-4 py-3 bg-slate-50 border-none rounded-xl focus:ring-2 focus:ring-indigo-500 transition-all placeholder:text-slate-400 text-slate-700">
            </div>
            <button type="submit"
                    class="px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-xl shadow-md shadow-indigo-200 transition-all active:scale-95 flex items-center gap-2">
                <span>Add</span>
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd" d="M10 3a1 1 0 011 1v5h5a1 1 0 110 2h-5v5a1 1 0 11-2 0v-5H4a1 1 0 110-2h5V4a1 1 0 011-1z" clip-rule="evenodd" />
                </svg>
            </button>
        </form>
    </div>

    <div class="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full border-collapse">
                <thead>
                <tr class="bg-slate-50/50 border-b border-slate-100">
                    <th class="text-left py-4 px-6 text-xs font-semibold uppercase tracking-wider text-slate-500">Task Description</th>
                    <th class="text-right py-4 px-6 text-xs font-semibold uppercase tracking-wider text-slate-500">Actions</th>
                </tr>
                </thead>
                <tbody id="task-table-body" class="divide-y divide-slate-100">
                @if(tasks.isEmpty())
                    <tr id="empty-state">
                        <td colspan="2" class="py-12 text-center text-slate-400">
                            <div class="flex flex-col items-center">
                                <svg xmlns="http://www.w3.org/2000/svg" class="h-12 w-12 mb-3 opacity-20" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                                </svg>
                                No tasks yet. Enjoy your day!
                            </div>
                        </td>
                    </tr>
                @else
                    @for(Task task : tasks)
                        @template.task-row(task = task)
                    @endfor
                @endif
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>