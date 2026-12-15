Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300482;
	b=Eo06op+tcLGXX73l/sTfpPqaCGG29kzdAk8wblu5NWiCpLpgRDeb5T78xW2Yv8//m/co
	 SXLgFIbXhOb2YRKY9n+utIDV1qZt22IBilDZJhC4ofx8K69aYQt18rHvOVlwqpx7DY9UD
	 LnuLArcZppQNFxOBvvdTdpETZkn1V8xO2ugn6ziIaSrWKmlruVy6vfqOf1RUST7owb/0K
	 BJYgwytuPo3nq5NPQRiKnc5v9i7Wp/r9Tzutf8Only7kqBX2i34IFXR30lyzRNcO8tWxc
	 npl1JcdnxvSHOWswuGP58L5+MbxR6JUGR39Ne9eY7njgX5m2zn8InpzWVl0wJ29Czeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300482;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4a+ZQzXP1AeaDVOG+U8N+Nyx1rYWZuGhFfbU+pyQtoY=;
	b=o6zNEEkbOzRT9pZgP/sZFLJmsjkz4u6zuSrheq8FBn6dqnSxUfqxGj67WoxmO5hVEio4
	 QiAabxT/dgESS8PUcsuKBGXlsWbvYHoNgw8/xvqzQ3/Ksrb5BlOVBCN9WKUjqH0l/XEOx
	 Vub990GKBbqOY1Y127JnsQKhHIHEYkT4a6IH2fRLylHUDgQIQxtx+7UKHc6C3eO/D668M
	 kHhZTAmFJhJi/v5KVqjyaOfQmVHXUascJm2B5CVsyuFfl6cpOEzt6mHE4vG5zkpUBFTYA
	 HN11Vi5sk9ANVJ0RxuF2jL6Tvzn0OQ/8aErADAW0Mrpl4fnRcvdm8CVaTyPhqwWPhfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nIEmG3dW;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE4D606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 02:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nIEmG3dW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797300477; bh=4a+ZQzXP1AeaDVOG+U8N+Nyx1rYWZuGhFfbU+pyQtoY=;
	h=From:To:Cc:Subject:Date;
	b=nIEmG3dW6aFMMHoenZZIbgz+RKzq93CBAp/lg8YMeQdUhtclT2QjBMQvwiFKEHoev
	 1011NF1vEfWaXpf03Lt39QUGjZf5R/n3PkjYPwJq+rxhniKkJpO9GXG31f2dokiyeE
	 8Rjli/MOsMQyyIkD9+qmEkcIrLcqciYixmFoJlE8=
Received: from server36.. ([2001:da8:b000:6213:2c68:3e71:7e23:672e])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 1F5AF628; Tue, 15 Dec 2026 10:07:53 +0800
X-QQ-mid: xmsmtpt1797300473t2r4ommzr
Message-ID: <tencent_0D09965CCC38B82BCC42687FD167B71B4406@qq.com>
X-QQ-XMAILINFO: M9VsxC5s0NEwh9Dw3bWxONOG+Xnc4ipJ8uQ0jFlDFaxjRpjA8rEvn8oaAxL2Lt
	 mqvPflAhEIhA+8iZudJ+ch+INhVSwFrt4keTvSCxa0/knKAo8EGrGRSkWG+GBkmXkv3sfbSXbq0D
	 fQjQqt8YHwNPWss3hk4VoL0E8pU8274ql1tH5VtMmQ6ghr9XiuD4Y6WzQJa7Wmc4oAUOth4xxWDD
	 huJsWb5H5KBmwdMSOcQdz7/A2lI5Lbula1owf9qrL/w/yFguNEufLgeXJAGM4tiRLfJZyX1lxA5T
	 87FA2nJn229k3YlowAi5gOuhtd3IkvaCqaqz2LEKTUpNStsWnA/vUDZ5rmggnR2nOgXxLPfViXxz
	 8tgC+OVoylDC1WjzGI6KQKNAAW7HXSyhaoycjfJW0lNth5Lp1Ombl938ejgxdPkjOWIl2sqe9T0e
	 8366oIN4p4CFoLKd4gtNZz3Ms5mBavI0r2uRusHJyrGhvYjANOYvfAs6oTvMtXIMR8Vl2ItQp4lb
	 axL55vTXeapRYDbcDhvfUoxW2PIIqOi3w7Mc+2k82nwTcrAvBVD4vGEj9jSDeN04POZMoKPTHUOU
	 Q/faZze3qcWGTAuFpz9THEdW98vAGaMtqpd+W+DxCPdoAFU+FpXbwlk+yrQOs62LvKoU6FVQlv5V
	 pncHqoSEv9OzH0baM5OKISKkSjH/Jv1qplnr/ylmaAemGj9Vrgkg6ORbmBhy1jxQ76DsByC6fBmc
	 9MQI4CfPBIozhDGZ6XfHLeZWM+IrWTpB/W7vprAjZbvSYK1iCxGu+hbmDzz+5PqV/ZAnVfiUlIFV
	 JbOsTIsLLWO6hlB0d4Y20LU//QexFI7aPnK3w/XR+udQ/Unc2UnM+TkiH0c6ny3tb/yeIo45LJ7t
	 /nhcsfM79efoVZtnuJEd4rA0fMEH59Eq89E6bAGtCKaLjLVgaoYqf4B4dP2MiqL/pi0rqQInpGEn
	 OnRFm9jx4I47g1iNrgS8wT1Ia9kIhIeLbkKPmaM+SAQsbr4ZGTQHbtuwOKdam4WYvt9C9ZgJ/5Xl
	 CT4hGQ+TgLmSjSStBWOkivFtlqlvtNloP4U3dAgZ45/rHexNamA92u5F9DdihE633EQDBCGMATSN
	 yVO+RY
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Syh-Xiong <1850029304@qq.com>
To: lgirdwood@gmail.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	daniel.baluta@nxp.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org
Cc: kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	Vijendar.Mukunda@amd.com,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v5] ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()
Date: Tue, 15 Dec 2026 10:07:50 +0800
X-OQ-MSGID: <20261215020750.363225-1-1850029304@qq.com>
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
Changes in v5:
  - Remove the redundant copy_from_user() after vmemdup_user().
    vmemdup_user() already allocates the buffer and copies header.length bytes
    from userspace, returning -EFAULT on failure, so the second copy was
    unnecessary and broke the "copy the userspace payload once" intent.
---
 sound/soc/sof/ipc4-control.c | 86 +++++++++++++++++++++++-------------
 1 file changed, 56 insertions(+), 30 deletions(-)

diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
index 665afea29d28..542865e29de5 100644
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
@@ -689,23 +698,47 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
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
 	}
 
+	if (!widget_found) {
+		dev_err(scomp->dev, "Widget not found for %s\n", scontrol->name);
+		ret = -ENOENT;
+		goto free_new_data;
+	}
+
+	mutex_lock(&swidget->setup_mutex);
+
 	if (!scontrol->old_ipc_control_data) {
 		/*
 		 * Create a backup of the current, valid bytes control. Cover
@@ -717,29 +750,22 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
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

