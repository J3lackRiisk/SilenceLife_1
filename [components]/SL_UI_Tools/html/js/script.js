




window.addEventListener('message', (e) => {
    let msg = e.data;

    if (msg.type == 'clipboard') {
        copyToClipboard(e.data.text);
    }
})




function copyToClipboard(text) {
	var node = document.createElement('textarea');
	var selection = document.getSelection();

	node.textContent = text;
	document.body.appendChild(node);

	selection.removeAllRanges();
	node.select();
	document.execCommand('copy');

	selection.removeAllRanges();
	document.body.removeChild(node);
}