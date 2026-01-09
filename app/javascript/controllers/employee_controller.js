import {Controller} from "@hotwired/stimulus"

// Connects to data-controller="employee"

let globalSelectedIds = []
export default class extends Controller {
    static targets = ["checkbox", "selectAll", "bar", "count"]

    connect() {
        // 每次翻页加载后，恢复之前已选中的勾选状态
        this.checkboxTargets.forEach(cb => {
            cb.checked = globalSelectedIds.map(String).includes(String(cb.value))
        })
        this.updateUI()
    }

    updateUI() {
        const count = globalSelectedIds.length
        this.countTarget.innerText = count
        this.barTarget.classList.toggle("hidden", count === 0)
    }

    toggleAll(e) {
        const isChecked = e.target.checked

        this.checkboxTargets.forEach(cb => {
            cb.checked = isChecked
            // 手动同步到全局数组
            const id = cb.value
            if (isChecked) {
                if (!globalSelectedIds.includes(id)) globalSelectedIds.push(id)
            } else {
                globalSelectedIds = globalSelectedIds.filter(i => i !== id)
            }
        })

        this.updateUI()
    }

    updateState(e) {
        // 确保 e 存在且 e.target 存在
        if (!e || !e.target) return

        const id = e.target.value
        if (e.target.checked) {
            if (!globalSelectedIds.includes(id)) globalSelectedIds.push(id)
        } else {
            globalSelectedIds = globalSelectedIds.filter(i => i !== id)
        }
        this.updateUI()
    }

    bulkDelete(event) {
        const form = event.target
        // 1. 清除旧的隐藏域
        form.querySelectorAll('input[name="ids[]"]').forEach(el => el.remove())

        // 2. 写入新的隐藏域
        globalSelectedIds.forEach(id => {
            const input = document.createElement("input")
            input.type = "hidden"
            input.name = "ids[]"
            input.value = id
            form.appendChild(input)
        })

        // 3. 监听提交成功事件来清空全局变量
        // 你也可以在视图的 turbo:submit-end 监听，或者这里直接监听一次
        form.addEventListener("turbo:submit-end", (e) => {
            if (e.detail.success) {
                globalSelectedIds = [] // 清空全局数组
                this.updateUI()        // 隐藏操作条
            }
        }, {once: true})
    }
}
