Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958555;
	b=4BUavTV6mEi6OnwmkTwfrmYd+e6jz/DciJApKLK5xLQbsZKEAJ0BY2MU2rpSegNgyLmb
	 o+Ag6L8kYG7GKT8yK6va28EqVx54Cq5XRsOyKdXOY806psPlRwtsMNUD0r1aTCXNuXDE9
	 sx4rHqEWSaYXu3/FcncJ4aRYDKtqFP+Xcj7bfVe55uHCiLfpEtftmDe0laoNVcYV60AFK
	 QhVidKkGt8H0rEUWgDydiQiho2jyBYHlwBWPxIGbWiWHMjlcSFRpJY3x2HyWlBzswnJTl
	 i9Sm9+LTf4QzoN8jJ1vi8gFO53H167hIzomBwbiDxaqWP13Or1yQYIFjZEdr2nMXEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958555;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xOGHhP2zJYoz+3pq38Z/j6zEBuIwetrXW2bkyjLugcE=;
	b=OKtxqpIS8AJIK6a3gRaB0yuWVdNYSzuHa0wV9OJEBuKU5lCX4Dxrhnqpe7Fpj/dWcQ6F
	 UB8Yn3naACgYjQi0j3WKg3KfXiywDNER3b/tCP7Di48EepODeRKHO2afbHyyi+JGLygOh
	 pe0TebhYA/PnvrcfqeDGk+cSThgQe7cCc0wA5oK3gQlxDuyUkXOu9YUaI+3ZdWIuUUCxi
	 2jZV2O7tfHHjjxHXjUIixKVsEDBeYM/yIFffIBf3lNzry6czNGpjBikQz+B/SQmYda8MM
	 rtSFBf+YKiUgPA2KbhrhYYAzGdMh6oxxkA1bEEyTMcwPAPAHdTEIwFQjFYgKafGeBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hcDzhM4P;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A7F606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hcDzhM4P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796958549; bh=xOGHhP2zJYoz+3pq38Z/j6zEBuIwetrXW2bkyjLugcE=;
	h=From:To:Cc:Subject:Date;
	b=hcDzhM4PJMiBfp3gWq6tpTTfrAwy7qy4DlW8EGe/BNl4xarF/PAu+HM7iFX4rxUyd
	 7yO/uvjiSknxS/MKa86KxIQzoHobM0MLqW7qymdaBHXnLRM0E4div+kKHA05I7/21e
	 wmavTFSN8U8+O8M1ZBKg/GY7JN0KR8uf8R1Qpc5U=
Received: from server36.. ([2001:da8:b000:6213:ec9a:ec2f:3311:219b])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2459487B; Fri, 11 Dec 2026 11:09:05 +0800
X-QQ-mid: xmsmtpt1796958545tsencf407
Message-ID: <tencent_E038BE6BD6C25C3FF0A78D9B5549829CC706@qq.com>
X-QQ-XMAILINFO: NU1WwRH9AHfmyBIiLEtVzmT1oPG39YwQuogqSR6TX4aqra7tUsm+gIkjPSEEZH
	 S6CD9UfLbLEKkyIrRZO4hiu3C//Ta/7z5bAkCgIm1T+NL7kZmmGx0SEd+FRNhJk/kobitelE8i4s
	 Oa6w0s3MCaC1vRP2hqWpR40PBIP2M3daE9bSES66pvrvzzy0ck+UC4ZN/JuGo9nD9WG/izNz3NIH
	 sGBN6hlI1MTqbNZjcVWoDRYbo1h37fR3KqkNpY6CzAHPL5uYYfSeFwnT3n0w2lfK8pu6TlWSe+9/
	 5AHaAItV3EVi21PX2KPguoNBviLPsDESezADc0WNsYxifuKJAx1HcrxXGkO/tKGo7aw75FOvRgic
	 oGOnVxIMHeHFrIBMa+Mq44eV5/EFbAXlU+3OAMt11onQuP5sZpIKareCjlzdHzNeRcjYAeRVJUOK
	 utXctskZIghxaix6dkHqFKfI8z7N0D6vJH6pVD8hdPPsKH1D3miy36sT1kOWDlqfi8lGaBtvqKQu
	 s5qwLsvJM9aG/0RDq0TBJK2hrAH9u24qfUZpm9Ay0ue6fcevr9tv1nl9rxaJwq6bL0EWKvx4gPYv
	 XK/aEdZRy8E2YGICnKjXtFhqbipKGCC1YVBAhpKhS14m5M2Zq0pzKS0YWymVLTpzM9i1hKnQ8M96
	 oq9ueW9V/PrLPIjVAC/1OJQU8bBV7/tGWylqq0zf5iBJyrygdshE/9zzEz9p91B5bTyD3wFI+LtL
	 PW+tmc6GxzsfEJeuSw0h2fDA/s6WQLk+c7qLbiUbUxqPwF1Sb912uYc5BhTT1Rx/MIYFKgQEwMYR
	 r4/17zQyAWLlQTWKMTZN5gsvdql3NsxyTbZLYd5WA5pvKqwwop1plz1QGJlqUsmZP+LpN+P27Jhg
	 2ceGiffqLYB4L9SvqNSylhuJX+FkglZaZFxwGM7RXQQSmIis3EIXCwrjcYGtYXMtP6DrUolAlCk5
	 YOmwarmSYG+wO46CvM3agY4Th39hMdG0WGuIwH3ocBygAYRaA5uEsxhmxcx/srpnaMCsZnBO9ZXC
	 JxmaHkmYggF1XEsVBX0zBLrrAUTVsOEC6GO9cC+igHM+3UqO7hZJGQrauOx0lv69JxgEhbEXATcT
	 oqtuW/
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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
Subject: [PATCH] ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()
Date: Fri, 11 Dec 2026 11:09:02 +0800
X-OQ-MSGID: <20261211030902.1440697-1-1850029304@qq.com>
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

sof_ipc4_bytes_ext_put() copies the ABI header from user memory into a
local variable and validates its magic and size. It then copies the
payload into the control buffer with a second copy_from_user() from the
same user pointer.

The two reads are not atomic: another thread, a shared mapping or
userfaultfd can change the user memory after the validation, so the
size that actually ends up in the kernel buffer is not necessarily the
one that was checked. This unvalidated size is then used as the payload
length in sof_ipc4_send_bytes_control_data() and
sof_ipc4_set_get_data(), where it is passed as the source length to
sof_mailbox_write(). A size larger than the control buffer therefore
results in an out-of-bounds read of kernel memory.

Fix by copying the data first and validating magic and size on the same
kernel buffer that is used afterwards. Also require the TLV payload to
contain the complete ABI header and the payload it declares, and read
the TLV pointer from user memory only once.

Fixes: a062c8899fed ("ASoC: SOF: ipc4-control: Add support for bytes control get and put")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 sound/soc/sof/ipc4-control.c | 69 +++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
index 665afea29d28..da706ecc4c50 100644
--- a/sound/soc/sof/ipc4-control.c
+++ b/sound/soc/sof/ipc4-control.c
@@ -653,8 +653,8 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	struct snd_soc_component *scomp = scontrol->scomp;
 	struct snd_sof_dev *sdev = snd_soc_component_get_drvdata(scomp);
 	struct sof_abi_hdr *data = cdata->data;
-	struct sof_abi_hdr abi_hdr;
 	struct snd_ctl_tlv header;
+	const unsigned int __user *tlv;
 	int ret;
 
 	/*
@@ -662,7 +662,7 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	 * the length (as bytes) is needed to know the correct copy
 	 * length of data from tlvd->tlv.
 	 */
-	if (copy_from_user(&header, tlvd, sizeof(struct snd_ctl_tlv)))
+	if (copy_from_user(&header, tlvd, sizeof(header)))
 		return -EFAULT;
 
 	/* make sure TLV info is consistent */
@@ -689,23 +689,15 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 		return -EINVAL;
 	}
 
-	/* Verify the ABI header first */
-	if (copy_from_user(&abi_hdr, tlvd->tlv, sizeof(abi_hdr)))
-		return -EFAULT;
-
-	if (abi_hdr.magic != SOF_IPC4_ABI_MAGIC) {
-		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
-				    abi_hdr.magic);
-		return -EINVAL;
-	}
-
-	if (abi_hdr.size > scontrol->max_size - sizeof(abi_hdr)) {
+	if (header.length < sizeof(*data)) {
 		dev_err_ratelimited(scomp->dev,
-				    "%u bytes of control data is invalid, max is %zu\n",
-				    abi_hdr.size, scontrol->max_size - sizeof(abi_hdr));
+				    "Bytes data size %u less than ABI header %zu\n",
+				    header.length, sizeof(*data));
 		return -EINVAL;
 	}
 
+	tlv = tlvd->tlv;
+
 	if (!scontrol->old_ipc_control_data) {
 		/*
 		 * Create a backup of the current, valid bytes control. Cover
@@ -721,26 +713,47 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 			return -ENOMEM;
 	}
 
-	/* Copy the whole binary data which includes the ABI header and the payload */
-	if (copy_from_user(data, tlvd->tlv, header.length)) {
-		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
-		       sizeof(*cdata) + scontrol->max_size);
-		scontrol->size = sizeof(*cdata) + sizeof(*data) + data->size;
-		kfree(scontrol->old_ipc_control_data);
-		scontrol->old_ipc_control_data = NULL;
-		return -EFAULT;
+	if (copy_from_user(data, tlv, header.length)) {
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

