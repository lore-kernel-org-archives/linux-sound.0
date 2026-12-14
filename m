Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249192;
	b=iW2CcxXRr+FCV7BrzNJVRQxhrX+9XgkGgBTczUDZ0U8b3X/5IqarCeSWuLVyujo1Fh9S
	 dPVEd/jzAxZN3GBOEY9anL9xePK4RA4sMPNSFvGR0PxM3+QEiDSYqlF97tql0q6kPRkyQ
	 R+8Q1O8uzO22lskWzothOxt4Z1Y99s8n3f0jTXbx2ZHsM0eLplbUW5W0Rdb0r8Hdt0QzF
	 MFweeb0Re9uMrjk7CGzzzXy4JzUDBVmgEVXzODo8iHORJvI5cHUUMN41uNdi35uqF32vP
	 EkQC34Ve6Q/y3EAiw4inBI43IWume2Wb82bYjOiY587rEw4mNfrJCsnGeQBMVEa8rZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249192;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=938ZxiJXccAvHYZbZaQvxHOlwGBOAxSi1mqQB8ZSJQs=;
	b=qeJcWneeUIDQm6jo2vjX/u8KFOGchRhdIvjXzfUOEo0A8kF1Lm8oZ0QKpNryRBQXtsEW
	 KV/Da80saY36yx25lBZjqG7UzB06xfhfIXZrEu3UuTdWICjS6nxHhuaPWyc8zqbkC8M5t
	 sd5A4fxDJpR+Jov7404XYCthzpr0ze1+gHWpBC1ixxUPMzxg8ewyp+tyyrz7rJmtvkzhU
	 yHs7ElWaDz6Y7YIMobL3ITO4iPhLPIhL82oxELHYzdoUYnmt8E3sBGIlTFoaPPKwnLm6G
	 SHVkA+g0dQlLp+rCrDltDHIHTpVmg348NWq+7mTBMcRT/5l+H4vCjq5DxKrL7nCI54A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Hutari00;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5AD606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Hutari00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797249186; bh=938ZxiJXccAvHYZbZaQvxHOlwGBOAxSi1mqQB8ZSJQs=;
	h=From:To:Cc:Subject:Date;
	b=Hutari00LQC/dQF92v6ulNi9LwwsPUlLgvlQc7ZfK9J4wOBZArH+fX07SmG6hRuu3
	 r4pWEJW20Al/DWbj2U/PzgC9F8Ju3Rh+PSBmN0M1XGwSN2T/0obGN1+yBFS3gI49yQ
	 tbGvjDR+1k28ML06HWrgydLISi4/JlQTr3Ld1vmE=
Received: from server36.. ([2001:da8:b000:6213:2c68:3e71:7e23:672e])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id D432FEEA; Mon, 14 Dec 2026 19:53:03 +0800
X-QQ-mid: xmsmtpt1797249183tsf6p9e2j
Message-ID: <tencent_59A71B7C89925CEEB8B2ABF1025D7FEDE706@qq.com>
X-QQ-XMAILINFO: NrdKXappzkRi9qc5qvPvF9l+p6e5vX0EkkkRpfdR5d6zzV3ZCh8p0FW4y6Gc4T
	 pcjWkPJ9AnYZhFSxbJab1IBTBlR6Qk2pX6ctDn0gFtVp0JaDMhiEiEjHFBy5AI0/T8IiDvzx05/n
	 QqVOPtwTuAK2RWZz7mP7LOChjfUpKsL1PtMGRT4Iq1t12VUrhOQWm4gvaAdavqVTnIMMk7BTQ3rN
	 f7wORxEdfKk9HOhc6joggEcq/fxXM9YnT4V/36xDyVI3o1RBkEvH2Tw5EvLDjsX82OPSMaqcDgHG
	 ZQHAjffsEwZc/Jdvlvx03Q5RLwit3NRqCes7W59yaIKyMMEIBM96j/wSCrC0vKxYyKFxp/EUjIMF
	 qssp6vZhKc3CeM7QjbgyvHJ0JZRknbBfbHs2LbzbuiD6XYZRzfVlaeqK6dHuZdBZmXKlRj3M5mtA
	 tFO9+lpgJM9Y0xngKk4YudQTbKpVZArXUqdXDWNM7zVFqLp7I+EmyqigzjmhMHXn9yKIunHUXRrA
	 /h8gGUAvO0A4dDAJ5hvCyQa1JPueiyQzZr9vJQQGKaqiVlJoXDG0jXjkymszNYUUHtZyK26xLQsp
	 U3PgLdjX/NJJh+j1iwAIN/Pn+FASPobzy6r2I/jGRQ5OI4FcftTvNNWOV+5H+EdRMNdOJbI2Fmkr
	 f0DPMBbzzN2BlTN2Z44WTrYqUTBUtiOksojxZIZlI1rWXA4YqPUtqk5Wkj2SYFdgEQrZMN2AQh//
	 qQQx8k6GWDizI6rEHto02S9vVyi3amp2uw91Mxv8UbpAlqpzbX8Xi9uJE48o66gS5uraOWPZYPcF
	 ZmgAH/7VpG2mMm2RAcPg7a3PG7CTr6+rFjLTDszbB5QBd62r85UKdj071O/Y0s+4XTrOMEZkyTuP
	 x4tGvK3mveUuy8o8K5FfsacTWvs9eSwen68gkxpg7MwSe/w5+QH0pmkmyS11uUEYu6ez1HwGT4ie
	 aHAfLd7/bwhDTmRMndft9/aBxrB/+rjwL0Mw4EjYXGJImUMSTtKBxE8XmS5bHX3cLAnLMtbZiRuM
	 QQRau7Ew/x7VaENaF3Ym/OkHglalp9v8c/EylolB6+z6AVECVyalZaEsUci0PRjhXraSKKxKDmRF
	 jK9wlf9CkaxcYI35Bq6ocrQRJhqQ==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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
Subject: [PATCH v3] ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()
Date: Mon, 14 Dec 2026 19:53:00 +0800
X-OQ-MSGID: <20261214115300.82905-1-1850029304@qq.com>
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
index 665afea29d28..3a5c50326fde 100644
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
+	new_data = kzalloc(header.length, GFP_KERNEL);
+	if (!new_data)
+		return -ENOMEM;
 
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
 	}
 
+	list_for_each_entry(swidget, &sdev->widget_list, list) {
+		if (swidget->comp_id == scontrol->comp_id) {
+			widget_found = true;
+			break;
+		}
+	}
+
+	if (!widget_found) {
+		dev_err(scomp->dev, "Widget not found for %s\n", scontrol->name);
+		ret = -EINVAL;
+		goto free_new_data;
+	}
+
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
+	kfree(new_data);
 	return ret;
 }
 
-- 
2.34.1

