Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240704;
	b=rW4fSI6lz6gLGGkcS58MQknYhvwG9Z6OhBLnQp2PM7gG7UvfPUdhNp2NazIyNStYWTH2
	 OBaLu8G9Izooh8+SA56ISXRRjRhf+8znYkKmXUats5PJLZ2HWandYi5WIxWD/THczbKUk
	 PFqv+DZoHaLg3LMxL6e/gQmsqKcTrUfijAui5gHDPjeS8RCiG9B5UKlPdV3V9csGq1o5a
	 VX6msKQCLiv4Q+LLaoyRlVX8RMrHrE46igoz6zyI9bX/N3FIqvmyU459w013ae9XbLCLY
	 buPXRbpKmGAv/gSn+80Eo1pKn2Ne6Y2k0OluT47h4/9K3jzpAVZ0cp1BzCr/ETQW3Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240704;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iTFvgTjlKLw27v5mOSQHyYddu4Gt9bI0+csDPiXGjtY=;
	b=TiogcLKJeYkzglAIkhxgdgfCC8x4YEkRQUyNIYhQbg9JOWDaLG5iymapjlbPoAur4nzI
	 iFAT+hwWvgU8YX86KzkxEECsDopk46XxigJZQ7S6vZq4DvJb3SowG3iHAZaJK2o3zFww1
	 yFY25SrY/7dt4MEIDBpV7q410Uoy274BrkZ+JPI2Ze3q0Turxmok3vBuSygvBOsc5oNPS
	 aTBs3xMs0s/1yWR3PKDJltCk4B6g6d3rITgDR8TjcCa26j75GVsIAs/1axSlHkuMMIApd
	 NgytA0DWhJ49L2lTbbRZgpTNk6XxigkOl/pTGSYZp/ayen2Kzi/Z8vWxFixo1GGOPMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TQtQQiGD;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396A8606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 09:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TQtQQiGD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797240693; bh=iTFvgTjlKLw27v5mOSQHyYddu4Gt9bI0+csDPiXGjtY=;
	h=From:To:Cc:Subject:Date;
	b=TQtQQiGDCnAkaAcRvO+vk6LIrWHqA53HlkpJizrBZe5S7cUdVnMinA/pFQA2ZIhjW
	 cn9hgu76W0s//kplGHgQUc7mTKp00BKMO9gyAyDLsbcCoWlk9Hb2X0NXPzsTmhdKTu
	 pi3P3hpGfVAXM/ds6BNTzodU1QU5I3NJFPBxuvNA=
Received: from server36.. ([2001:da8:b000:6213:593f:7052:1fe4:e892])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 7DE85AEF; Mon, 14 Dec 2026 17:31:30 +0800
X-QQ-mid: xmsmtpt1797240690tmueplgu1
Message-ID: <tencent_093E13DDE44B3EE5B0C6815CDF178EFBE309@qq.com>
X-QQ-XMAILINFO: OOX7rA0uS0hf4lPCxP0FU3DhiWCpg8LpfN5+Q4WTgS275sZ/8MLs2nCsZQNkBg
	 UiB5f2knxL0t2XbZXqIddjXh2mJBLTstN5wIayd6CrZxhkJ3VDNYqbmcHsIQ1R0/kUiHOup4xN1o
	 XxBfmQoR1SoF5X2QLOWbnssLakLxH5QZXUTL/b33NBfaVVn1n3zs601h9OYcRwm9aRZLjgb8fmas
	 5ZjS2PLws6GFcc6JWicad3fuXQm62JAcPF/8GgPOkBZcv+MPWAnOVhMt/Su+pjYdjnYuiqMSjGLU
	 9qGhX5Lzcu/txRw47nusAgewwywSps24JoJtXMnAhxMEPetU8immwkh8wqtNyFHTkfyyIeZI/qBs
	 OeT5dI1qZe/GQXPBHdgGDYIRKWbk8eJTCSz7ByVyGv1pPocwe+XnyADSqnvECKzOTbfW5+kUnrLO
	 H5k6WQxie8WZm2tbCbkmPrQHIwdXK+v5BQiD+QZXvPYSOr1U+kNR65LXAVQTA/DaiFiVLQ7M0UTH
	 IjPTRP2EZepiGyFmQtHfG+K5Xh96wLpINq7LhLTxsxJW00bkvFoSkY3d8odgGp8cGRDpch/QbPjZ
	 9PytywUmmAiLFrQFg+H2b+ODVkc89GrgK9QbaHdodMhmpJBm+LT5o05Hm51gmxjvvPG6R/B4rTS5
	 ESS46Wh3SblwY8BdiH9Rgql3zcbSfoNgisHrudYXimDVSJQqoAcWWigSYHKz5sQnJWF3U1A9MmGI
	 bFoM0oMxnzZtM0gTc6WHTAOZytvNysUbgkA3ezemu/J+ZYoYZDudQcuAhm42O2ObddnjzNCgmQBI
	 If6WAW12z/0t6hX/svnYtqGU0Y8/ktq2sq14QctIf14ZfxMFaNFtWkztrj4SQTHekEDgNgosMZlX
	 OQRZNZZOEbDn4nM7ePJHPnL//HSibwo5A5Vw/CNXVu00fyOXVt+qP5MqmKMV0sdbdvmHQXdUFCvu
	 BZk6emWJ1oaPWLJQTd7zWUjYOYIfIHLkK6iC56Co5xSUPnmz6DCBbgif6UU2jCn+iEoMsj/nAw5g
	 E+MRI3+T38YLpg0jpeLRdBXZpcE9+lrsWGwi+posmPnlt4mvwYg/JsB4wfuGA4tHMXOKHjFOlV6U
	 /2U6iTvdwfr/744LZh0HhBD+/4XA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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
Subject: [PATCH v2] ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()
Date: Mon, 14 Dec 2026 17:31:27 +0800
X-OQ-MSGID: <20261214093127.4140422-1-1850029304@qq.com>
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

The ABI header is validated on a local copy from user memory, but the
data is then copied again from the same user pointer and used without
revalidation. Concurrent modification of user memory can change
data->size, which is later used as a length when sending the payload to
the DSP, causing an out-of-bounds read of kernel memory.

Revalidate the header on the kernel buffer after the second copy, and
restore the backup if validation fails.

Fixes: a062c8899fed ("ASoC: SOF: ipc4-control: Add support for bytes control get and put")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 sound/soc/sof/ipc4-control.c | 60 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
index 665afea29d28..9c1d60c5528b 100644
--- a/sound/soc/sof/ipc4-control.c
+++ b/sound/soc/sof/ipc4-control.c
@@ -662,7 +662,7 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	 * the length (as bytes) is needed to know the correct copy
 	 * length of data from tlvd->tlv.
 	 */
-	if (copy_from_user(&header, tlvd, sizeof(struct snd_ctl_tlv)))
+	if (copy_from_user(&header, tlvd, sizeof(header)))
 		return -EFAULT;
 
 	/* make sure TLV info is consistent */
@@ -681,6 +681,13 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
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
@@ -689,19 +696,17 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 		return -EINVAL;
 	}
 
-	/* Verify the ABI header first */
 	if (copy_from_user(&abi_hdr, tlvd->tlv, sizeof(abi_hdr)))
 		return -EFAULT;
 
 	if (abi_hdr.magic != SOF_IPC4_ABI_MAGIC) {
-		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
-				    abi_hdr.magic);
+		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n", abi_hdr.magic);
 		return -EINVAL;
 	}
 
 	if (abi_hdr.size > scontrol->max_size - sizeof(abi_hdr)) {
 		dev_err_ratelimited(scomp->dev,
-				    "%u bytes of control data is invalid, max is %zu\n",
+				    "Bytes data size %u exceeds max %zu\n",
 				    abi_hdr.size, scontrol->max_size - sizeof(abi_hdr));
 		return -EINVAL;
 	}
@@ -721,26 +726,47 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 			return -ENOMEM;
 	}
 
-	/* Copy the whole binary data which includes the ABI header and the payload */
 	if (copy_from_user(data, tlvd->tlv, header.length)) {
-		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
-		       sizeof(*cdata) + scontrol->max_size);
-		scontrol->size = sizeof(*cdata) + sizeof(*data) + data->size;
-		kfree(scontrol->old_ipc_control_data);
-		scontrol->old_ipc_control_data = NULL;
-		return -EFAULT;
+		ret = -EFAULT;
+		goto err_restore;
+	}
+
+	if (data->magic != SOF_IPC4_ABI_MAGIC) {
+		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n", data->magic);
+		ret = -EINVAL;
+		goto err_restore;
+	}
+
+	if (data->size > scontrol->max_size - sizeof(*data)) {
+		dev_err_ratelimited(scomp->dev,
+				    "Bytes data size %u exceeds max %zu\n",
+				    data->size, scontrol->max_size - sizeof(*data));
+		ret = -EINVAL;
+		goto err_restore;
+	}
+
+	if (data->size > header.length - sizeof(*data)) {
+		dev_err_ratelimited(scomp->dev,
+				    "%u bytes of control data exceeds the %zu bytes provided\n",
+				    data->size, header.length - sizeof(*data));
+		ret = -EINVAL;
+		goto err_restore;
 	}
 
 	ret = sof_ipc4_set_get_bytes_data(sdev, scontrol, true, true);
 	if (!ret)
-		/*
-		 * Update the cdata size. Use the payload size from the control
-		 * data so that a restore of the last known good configuration
-		 * does not get overwritten with the size of rejected data.
-		 */
 		scontrol->size = sizeof(*cdata) + sizeof(*data) + data->size;
 
 	return ret;
+
+err_restore:
+	/* Restore the last known good configuration */
+	memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
+	       sizeof(*cdata) + scontrol->max_size);
+	scontrol->size = sizeof(*cdata) + sizeof(*data) + data->size;
+	kfree(scontrol->old_ipc_control_data);
+	scontrol->old_ipc_control_data = NULL;
+	return ret;
 }
 
 static int _sof_ipc4_bytes_ext_get(struct snd_sof_control *scontrol,
-- 
2.34.1

