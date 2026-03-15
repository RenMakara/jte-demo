@import com.makara.jte.Task
@param Task task
<tr id="task-${task.getId()}"
    class="group hover:bg-slate-50/80 transition-all duration-300 ease-in-out">

    <td class="py-4 px-6 text-slate-700 font-medium border-b border-slate-100 group-last:border-none">
        <div class="flex items-center gap-3">
            <div class="h-2 w-2 rounded-full bg-indigo-400"></div>
            ${task.getDescription()}
        </div>
    </td>

    <td class="py-4 px-6 text-right border-b border-slate-100 group-last:border-none">
        <button hx-delete="/delete-task/${task.getId()}"
                hx-target="closest tr"
                hx-swap="outerHTML swap:400ms"
                hx-confirm="Are you sure?"
                class="inline-flex items-center gap-1 px-3 py-1.5 bg-white border border-slate-200 text-slate-400 text-sm font-medium rounded-lg hover:bg-red-50 hover:text-red-600 hover:border-red-200 transition-all active:scale-95 shadow-sm">
            <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
            </svg>
            Delete
        </button>
    </td>
</tr>

<style>
    /* Smooth fade-out for hx-swap="outerHTML swap:400ms" */
    tr.htmx-swapping {
        opacity: 0;
        transform: translateX(20px);
        transition: all 400ms ease-out;
    }
</style>