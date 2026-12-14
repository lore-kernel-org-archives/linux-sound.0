Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251260;
	b=dVtWj3OhyImYztH3tYbHV43SoN7U3ksCmv4VgcHWGyMAaYjxZa2NBuoq2lAzmOHmUsDU
	 BUpImylzpQU0FaNeJxy5zPhfvmpqphYk1c5gzQ4ehacg8ttWNRgICdeexD8ASfGFpRLKU
	 uPmyU5Yi9TWbugAxp+Ftkn0q5O0JLkkkKA64mE6uafm3qJrzRFeGwaOHD59uPmXxGAKyk
	 o2mOmzFJ52mdefIlEnUUQywKiOfTLiz2Qh6d3TIJJmDbnnVckqHHgw0Dp3dE7hWqYLt9e
	 8Go1YPV9xxQXPBk7mp7z5RdxLMC5jJoPQNVU1v2wWnZoPCG7JTn113RaAuV0McAFtxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251260;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ODQNs4p4vQwdHPAPWeumZKXEIjgq4gHJILbGj3hPM58=;
	b=yyRfxHYoPwccNpM7EAtyn0cbX97upgCAdpZfJLZ9Nv14vqds1HHFA9tdQ3TCZX8wax72
	 vj9O8lVsjaQRDyW8XXEmhRvTBqOACvzgcLtxITvMmu01CeY/dbuYfeFm80z4gesDOTHaK
	 +pHokQsd0GcP0hWhVMJ+5/TFiBldmzLYh6y5IVxRhc4mQk3m89TzOa3YW284PgRl4EA+R
	 scKYVE/T11I/mvlbMJFs05mMPVLd20tzX9QLG+si+V7xIZD4GGoYIDr6BTLWBQvrCjjAa
	 82vpc+WQaLxoDJPqKh0iGvr4VAqICsFlzqtMUhNDlb05DAuiPzLFV1lvdyEEMCbvKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RFeI6DjW;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A33606A32E
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 12:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RFeI6DjW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797251248; bh=ODQNs4p4vQwdHPAPWeumZKXEIjgq4gHJILbGj3hPM58=;
	h=From:To:Cc:Subject:Date;
	b=RFeI6DjWo8eINbjMXnPWHF5MnUdxB7rvkgPGWPXlZCMxJyBCbS30svmT6ZVdEyoYz
	 wk4kYyMlSC2H4ONSuPZLxU0h+ZjxZLWiNl4iJuj38/8pKKi3RndUopErTsQ99GDTY6
	 WC0JZiqQPqjT5yKLwRuERMOaWnqebkQ1/pxzn3ck=
Received: from server36.. ([2001:da8:b000:6213:2c68:3e71:7e23:672e])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6D82EE53; Mon, 14 Dec 2026 20:27:24 +0800
X-QQ-mid: xmsmtpt1797251244tl48xzby0
Message-ID: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
X-QQ-XMAILINFO: OGvxYKx7ShGEUNbiQEIlEoLmkDySy/e/8c6xhlsW8OPhSyWrxqF7OIxyXlbi+B
	 /rIHD+jD/qmsPCDCW+o6/4jGHNU5oFCmvjcuwft4nMI3Bq/l5yx7rYu2Dj24v0vlmOlpfLjvwjlh
	 r8SLOPyAYDbUAl2yYF9W8JZUc9TE3fYjf65vcIPVO43pOzmK84wSYG8RHTDV5T3NlkVJYVwGbKc+
	 Qt6lLeliY3diMv3DeiBRC3NIQH6Z5MmW2ib+xRobW1lqIaGRpBpTA0MzyzY+LrTOBsoK010Q1yoz
	 xAjqplM1KroGNLoGu9gatDXot3O83keFFxV6l/zFWXzr+wmY2TjFQf80+cvY5S47gE5DdnMcKkCU
	 gOWj6cUryWSgSdrVExBjIQD8zXQm2IJX/XKgg1kiQdb2Jk/LuorDw/1Hvov7vp/9+8MPkC8369+5
	 Bz4du5QPqjqgINS5r5w7p+VZ/tgoNg6VyxbnutI+4Bk9JDzzeNxy0n+FmzBTVQO8/RjizryiHDYK
	 T3wikCs825RJa70Zd43eeS6Yajd19KygXE03PlVkFeEVB6RAi8qr143n4tkWJvPwjuxPqFpELSSj
	 fOOoqwVTd6PBFRincGrZ1UpOIFqUf6id8VizBtJufT7Via4VDXI702H2CEvVOMznPsiuVw28HHMl
	 g2zPWLbI9rcfU1bJpJMkiLWeYEy2trRZ7UAPn6GkBmaoLCtcW2f4y9WzO61JaBg+Wqw0xUkqesFd
	 cM7w3ijzplL6h3kqVuCBdflf1k8JPD/T0vOkn0zKStGEcBW0FGKi+WrwI8HcvcimdWmjdrnvJIoy
	 iwa/rUn0gQHBrhAzTTOouj34YCkc3Mqkuf/txYWX0jDBVg41zU1m0uBkBFjoV8YKvfis0V0rm8Z1
	 FaoeYK6CyLX3Z3iycAgcxjnmEQK3DWNpFmQM6FwkC/w/9hJ0XytJ4KNAnbRtdUp2G20b/jaaLhkF
	 9DVZ1v12ZouwkdVgYgEV7rdkLEaIz8U29n2BMM2M/PonUuWRi/TORX+dkA3QjrSQWzIWUImB3wP9
	 CdY6eizxkIQ61f5xWuGe7HgJQOuSuhVfuUzeDbqq43R/s/E96CtJzn3Lr1EJd8ZW7joyFVs0IOWy
	 LqtLyOmHG1L53Ssvx4DheXs/yEso57Tr/dw/s+yx/mH1atFN37Bz0SAXg6HjaOnxJxVZUug82TXG
	 fXur4=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Syh-Xiong <1850029304@qq.com>
To: lgirdwood@gmail.com
Cc: peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	daniel.baluta@nxp.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	Vijendar.Mukunda@amd.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v4] ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()
Date: Mon, 14 Dec 2026 20:27:19 +0800
X-OQ-MSGID: <20261214122719.90888-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The function validates the ABI header from one userspace read and then
copies the payload from the same user pointer, so concurrent modification
of the user buffer can make the copied data->size differ from the
validated value. The unchecked size is later used as a length when sending
the payload to the DSP, causing an out-of-bounds read of kernel memory.

Data is also written into the live scontrol->ipc_control_data before being
validated and without holding swidget->setup_mutex, which exposes it to
concurrent widget setup and races on the backup handling in the error path.

Fix by copying the TLV payload once into a temporary kernel buffer,
validating it there (including that it holds a complete ABI header and the
declared payload), and only then updating scontrol->ipc_control_data and
sending the IPC while holding swidget->setup_mutex.

Fixes: a062c8899fed ("ASoC: SOF: ipc4-control: Add support for bytes control get and put")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 sound/soc/sof/ipc4-control.c | 91 ++++++++++++++++++++++++------------
 1 file changed, 61 insertions(+), 30 deletions(-)

diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
index 665afea29d28..e002673f02a2 100644
--- a/sound/soc/sof/ipc4-control.c
+++ b/sound/soc/sof/ipc4-control.c
@@ -653,8 +653,10 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	struct snd_soc_component *scomp = scontrol->scomp;
 	struct snd_sof_dev *sdev = snd_soc_component_get_drvdata(scomp);
 	struct sof_abi_hdr *data = cdata->data;
-	struct sof_abi_hdr abi_hdr;
+	struct sof_abi_hdr *new_data;
 	struct snd_ctl_tlv header;
+	struct snd_sof_widget *swidget;
+	bool widget_found = false;
 	int ret;
 
 	/*
@@ -662,7 +664,7 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	 * the length (as bytes) is needed to know the correct copy
 	 * length of data from tlvd->tlv.
 	 */
-	if (copy_from_user(&header, tlvd, sizeof(struct snd_ctl_tlv)))
+	if (copy_from_user(&header, tlvd, sizeof(header)))
 		return -EFAULT;
 
 	/* make sure TLV info is consistent */
@@ -681,6 +683,13 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 		return -EINVAL;
 	}
 
+	if (header.length < sizeof(*data)) {
+		dev_err_ratelimited(scomp->dev,
+				    "Bytes data size %d less than ABI header %zu\n",
+				    header.length, sizeof(*data));
+		return -EINVAL;
+	}
+
 	/* Check header id */
 	if (header.numid != SOF_CTRL_CMD_BINARY) {
 		dev_err_ratelimited(scomp->dev,
@@ -689,23 +698,52 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 		return -EINVAL;
 	}
 
-	/* Verify the ABI header first */
-	if (copy_from_user(&abi_hdr, tlvd->tlv, sizeof(abi_hdr)))
-		return -EFAULT;
+	new_data = vmemdup_user(tlvd->tlv, header.length);
+	if (IS_ERR(new_data))
+		return PTR_ERR(new_data);
 
-	if (abi_hdr.magic != SOF_IPC4_ABI_MAGIC) {
-		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
-				    abi_hdr.magic);
-		return -EINVAL;
+	if (copy_from_user(new_data, tlvd->tlv, header.length)) {
+		ret = -EFAULT;
+		goto free_new_data;
+	}
+
+	if (new_data->magic != SOF_IPC4_ABI_MAGIC) {
+		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n", new_data->magic);
+		ret = -EINVAL;
+		goto free_new_data;
 	}
 
-	if (abi_hdr.size > scontrol->max_size - sizeof(abi_hdr)) {
+	if (new_data->size > scontrol->max_size - sizeof(*new_data)) {
 		dev_err_ratelimited(scomp->dev,
-				    "%u bytes of control data is invalid, max is %zu\n",
-				    abi_hdr.size, scontrol->max_size - sizeof(abi_hdr));
-		return -EINVAL;
+				    "Bytes data size %u exceeds max %zu\n",
+				    new_data->size, scontrol->max_size - sizeof(*new_data));
+		ret = -EINVAL;
+		goto free_new_data;
+	}
+
+	if (new_data->size > header.length - sizeof(*new_data)) {
+		dev_err_ratelimited(scomp->dev,
+				    "%u bytes of control data exceeds the %zu bytes provided\n",
+				    new_data->size, header.length - sizeof(*new_data));
+		ret = -EINVAL;
+		goto free_new_data;
+	}
+
+	list_for_each_entry(swidget, &sdev->widget_list, list) {
+		if (swidget->comp_id == scontrol->comp_id) {
+			widget_found = true;
+			break;
+		}
+	}
+
+	if (!widget_found) {
+		dev_err(scomp->dev, "Widget not found for %s\n", scontrol->name);
+		ret = -ENOENT;
+		goto free_new_data;
 	}
 
+	mutex_lock(&swidget->setup_mutex);
+
 	if (!scontrol->old_ipc_control_data) {
 		/*
 		 * Create a backup of the current, valid bytes control. Cover
@@ -717,29 +755,22 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 		scontrol->old_ipc_control_data =
 			kmemdup(scontrol->ipc_control_data,
 				sizeof(*cdata) + scontrol->max_size, GFP_KERNEL);
-		if (!scontrol->old_ipc_control_data)
-			return -ENOMEM;
+		if (!scontrol->old_ipc_control_data) {
+			ret = -ENOMEM;
+			goto unlock;
+		}
 	}
 
-	/* Copy the whole binary data which includes the ABI header and the payload */
-	if (copy_from_user(data, tlvd->tlv, header.length)) {
-		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
-		       sizeof(*cdata) + scontrol->max_size);
-		scontrol->size = sizeof(*cdata) + sizeof(*data) + data->size;
-		kfree(scontrol->old_ipc_control_data);
-		scontrol->old_ipc_control_data = NULL;
-		return -EFAULT;
-	}
+	memcpy(data, new_data, header.length);
 
-	ret = sof_ipc4_set_get_bytes_data(sdev, scontrol, true, true);
+	ret = sof_ipc4_set_get_bytes_data(sdev, scontrol, true, false);
 	if (!ret)
-		/*
-		 * Update the cdata size. Use the payload size from the control
-		 * data so that a restore of the last known good configuration
-		 * does not get overwritten with the size of rejected data.
-		 */
 		scontrol->size = sizeof(*cdata) + sizeof(*data) + data->size;
 
+unlock:
+	mutex_unlock(&swidget->setup_mutex);
+free_new_data:
+	kvfree(new_data);
 	return ret;
 }
 
-- 
2.34.1

