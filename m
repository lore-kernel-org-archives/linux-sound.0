Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913412;
	b=EPMS/LRvfZrtUrCiI0BvvO5mlcJkzE26s7MST26vDnpf2gt9A4EOa6yuccvIA8wreege
	 Uqu9hykmQSMfGA/HTjm/fnMmbxOHprDKeOJ7k8PtYvRsEt0jOD+7Tl0RisTzk8d43lXlf
	 e1JMjpfDZHZgMd3RjRnKtBzU83UoflvQoNjKtMaKxW/0dOZsI+GsCZ4BsH1VyPns0Ern0
	 5VhfeD2PbqRB3tFSNiLpLpjLA6eOziBUWGngNgaLKHnAgU0yOVHWW+jj+my0gFUw+/OjM
	 KL2JN2TswzZles5GGbc0M9lb66RkLvkKFXJHmNX1PuKFoaAyCo2hH6ePdm0/SZSXFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913412;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xg5nr2bP0LsgwUp4bvdYJXJVEHUFs3wQBxEOvR0RWpg=;
	b=4KBvbod9DMPAPov0ZOfYrRxW/MHWwSt74pdppAfuQZoLa93Zo1cv871Zj8dA5cmQ7oTY
	 PssRO+ny17iaW2uFMxNteznv5gycKoBt8mxgRCe8SYUdDVvQAlIS6gVQJeFk4+e0WJKib
	 J3TKTAkFP3Gi/4r3kaJsNY415LQ73LEAYRqbzanB0usVEcvezLvjx4UvpPIHKIOPTlcWy
	 mTK+fxiXQvNqLJQQw/FafVGPpi+JbQyVlzxVujn+Flq5b5KCQvECPyTghnbhyzX9Mf00M
	 wSYJRDyE21rEibt/sUEe+isbIp0q0ceemt64l5ytdfEhsQFBxu270wr5NZ8rx7QG19Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Zosqalqy;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3311606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3311606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Zosqalqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796913407; bh=Xg5nr2bP0LsgwUp4bvdYJXJVEHUFs3wQBxEOvR0RWpg=;
	h=From:To:Cc:Subject:Date;
	b=ZosqalqyqP5T8WJsmg79wJ3DAGBga13Bth5gLUgmZldsmd+2Jo8JPswdUCaqwcshE
	 liCyunEny9KxMrbMXQU8lWHYmzJGx2Nxr9kTtQjNMC9PCKbffUMuOdXVyXFGKkQQJZ
	 JnDuxlHy79iM4v9kkJiwBPtRNpy/SG+wH0nc78pU=
Received: from server36.. ([2001:da8:b000:6213:ec9a:ec2f:3311:219b])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 92C3FA17; Thu, 10 Dec 2026 22:36:44 +0800
X-QQ-mid: xmsmtpt1796913404ta8wsa0a3
Message-ID: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
X-QQ-XMAILINFO: OOO9dHjlsLs7aursFDWWLILMfZJ6dbhD9iijIQdzGwlpsfsWfCMsNanyeXqoHl
	 Qv+RiJ89wxrT9ck4Vk4CxgmsRC9xfQbpstDPrT9Ps4/oODOZyixE9eI3Tfma+cdJTpBhnkG/0HAn
	 wlmHpznJOggc1BP+Ul1gw39lv6beebm1+YuXipxzI1dmK0Ba319ECNvxYqiS9fShAiM+7TuobMpl
	 WkRx3o4Q3DzpDVcLvfrjRcbs3pvr1y5OnsDp7ZoYyc3SVojnGixuzUXRJ1eXvE8kb+B/lrLeVoUe
	 BMdL/9TtGjBhWFwVqcexM4e7bEED3VEgc3Lv6jHMu32nAYygYMxJGUkZcpoeCJWKP38XVYeeg8eg
	 fXMJq3x6cTBNeVnnxDmop8yutolZJ0MKCoq3roJ4LHURna6edwt7hCDZzM47fXJ5zx4RdPVEbyUu
	 10xV02Uyajp94uxQjVT2dIgJCvhhzklqgSZYRL25lgt2b72gD/MCdIK4rg4vPx/XXOxvSRzh22Iv
	 06mWnPPcNROI4H7KV71tUt0vBr5BdI6SWL2KcOn6J1FmcbtJKkZX9WD/pnhkSmvlpkQTMtvyefSt
	 sofFVUB4O7X1UhjLtX4RlxCmm+ergBFbTQQPGXBZV08bFJaMPMeolFkgttEkUfLJatiQC7Q2iyHt
	 DhNnFCncf+ik26W2ZOBWGMHPEcszF381ZFXmpon/cMvZ422UcsVTEQRbZQ9ptpbymYDXInw2wOc3
	 HTMSLaPeetXDgBu+s6sQCzOhV1VY28rTaLv2v9tygGon3SBclFTFSpV+R6WhrR+BC6CUFMYKV51i
	 +oifqkBUlPmlQiH4kDG/PhlrtzStazuZbWpF5v9dR26Aedj3iYynkaY9OhPy+e6t0JV68VASDAob
	 RwyaxR270eW1tuJaOAiPK0HkJvqQM+y8JFSeHOSpIWFbR1MfjMuMToc+eVCNbEj9Dj/3WyEGAWLO
	 kNCy32kCSYGiTSEpKEPpxnEhdrqVuq/2/+H+hTypfeM5LNZkl9rCZjdEdZ5/Ym6mPr+Ybl2k0Tyj
	 K+s+yyWWulM9jMyxy9mJ3LT5LitLo0OKvFWME1cbsLZEqRweBH9frONtJGoavq5VaZjTctaRcf4g
	 WqN+ba2DixiLPJUVw=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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
Subject: [PATCH] soc/sof: Handle TOCTOU in sof_ipc4_bytes_ext_put
Date: Thu, 10 Dec 2026 22:36:41 +0800
X-OQ-MSGID: <20261210143641.1211097-1-1850029304@qq.com>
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

sof_ipc4_bytes_ext_put() validates the ABI header by copying it into a
local struct and then copies the payload from the same user address with
a second copy_from_user().  The validated header and the data that is
actually handed to the firmware are therefore two independent reads of
user memory and userspace can change the buffer in between.

The values that are used later (abi_hdr.size as msg.data_size, abi_hdr.type
as the parameter ID) are taken from the second, unvalidated read, so a
caller that rewrites the buffer between the two copies can pass a valid
size for the check and an arbitrary size into the control buffer.  That
size is then used as the payload length in
sof_ipc4_set_bytes_control_data() and sof_ipc4_set_get_data(), resulting
in an out-of-bounds read of the control data allocation.

Fix this by fetching the payload once with memdup_user() and validating
that single copy before it is published to the control buffer.  Also
require the payload to be large enough to contain a complete ABI header
and bound abi_hdr.size by the number of bytes that were actually copied.

Finally, update scontrol->size only after the SET succeeded.  With the
current ordering the backup created for error recovery is smaller than
scontrol->size at the time sof_ipc4_set_get_kcontrol_data() restores it,
so a failed SET reads past the end of old_ipc_control_data.

Fixes: a062c8899fed ("ASoC: SOF: ipc4-control: Add support for bytes control get and put")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 sound/soc/sof/ipc4-control.c | 66 +++++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 31 deletions(-)

diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
index e29c8d89284a..3affccbcb544 100644
--- a/sound/soc/sof/ipc4-control.c
+++ b/sound/soc/sof/ipc4-control.c
@@ -628,29 +628,30 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	struct snd_soc_component *scomp = scontrol->scomp;
 	struct snd_sof_dev *sdev = snd_soc_component_get_drvdata(scomp);
 	struct sof_abi_hdr *data = cdata->data;
-	struct sof_abi_hdr abi_hdr;
 	struct snd_ctl_tlv header;
+	struct sof_abi_hdr *new_data;
+	int ret;
 
 	/*
 	 * The beginning of bytes data contains a header from where
 	 * the length (as bytes) is needed to know the correct copy
 	 * length of data from tlvd->tlv.
 	 */
-	if (copy_from_user(&header, tlvd, sizeof(struct snd_ctl_tlv)))
+	if (copy_from_user(&header, tlvd, sizeof(header)))
 		return -EFAULT;
 
 	/* make sure TLV info is consistent */
-	if (header.length + sizeof(struct snd_ctl_tlv) > size) {
+	if (size < sizeof(header) || header.length > size - sizeof(header)) {
 		dev_err_ratelimited(scomp->dev,
-				    "Inconsistent TLV, data %d + header %zu > %d\n",
-				    header.length, sizeof(struct snd_ctl_tlv), size);
+				    "Inconsistent TLV, data %u + header %zu > %u\n",
+				    header.length, sizeof(header), size);
 		return -EINVAL;
 	}
 
 	/* be->max is coming from topology */
 	if (header.length > scontrol->max_size) {
 		dev_err_ratelimited(scomp->dev,
-				    "Bytes data size %d exceeds max %zu\n",
+				    "Bytes data size %u exceeds max %zu\n",
 				    header.length, scontrol->max_size);
 		return -EINVAL;
 	}
@@ -658,49 +659,52 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_control *scontrol,
 	/* Check header id */
 	if (header.numid != SOF_CTRL_CMD_BINARY) {
 		dev_err_ratelimited(scomp->dev,
-				    "Incorrect numid for bytes put %d\n",
+				    "Incorrect numid for bytes put %u\n",
 				    header.numid);
 		return -EINVAL;
 	}
 
-	/* Verify the ABI header first */
-	if (copy_from_user(&abi_hdr, tlvd->tlv, sizeof(abi_hdr)))
-		return -EFAULT;
-
-	if (abi_hdr.magic != SOF_IPC4_ABI_MAGIC) {
-		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
-				    abi_hdr.magic);
+	if (header.length < sizeof(*new_data)) {
+		dev_err_ratelimited(scomp->dev,
+				    "Bytes data size %u is too small for header\n",
+				    header.length);
 		return -EINVAL;
 	}
 
-	if (abi_hdr.size > scontrol->max_size - sizeof(abi_hdr)) {
-		dev_err_ratelimited(scomp->dev,
-				    "%u bytes of control data is invalid, max is %zu\n",
-				    abi_hdr.size, scontrol->max_size - sizeof(abi_hdr));
-		return -EINVAL;
+	new_data = memdup_user(tlvd->tlv, header.length);
+	if (IS_ERR(new_data))
+		return PTR_ERR(new_data);
+
+	if (new_data->magic != SOF_IPC4_ABI_MAGIC) {
+		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
+				    new_data->magic);
+		ret = -EINVAL;
+		goto free_new_data;
 	}
 
 	if (!scontrol->old_ipc_control_data) {
 		/* Create a backup of the current, valid bytes control */
 		scontrol->old_ipc_control_data = kmemdup(scontrol->ipc_control_data,
 							 scontrol->size, GFP_KERNEL);
-		if (!scontrol->old_ipc_control_data)
-			return -ENOMEM;
+		if (!scontrol->old_ipc_control_data) {
+			ret = -ENOMEM;
+			goto free_new_data;
+		}
 	}
 
 	/* Copy the whole binary data which includes the ABI header and the payload */
-	if (copy_from_user(data, tlvd->tlv, header.length)) {
-		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
-		       scontrol->size);
-		kfree(scontrol->old_ipc_control_data);
-		scontrol->old_ipc_control_data = NULL;
-		return -EFAULT;
-	}
+	memcpy(data, new_data, header.length);
+	kfree(new_data);
 
-	/* Update the cdata size */
-	scontrol->size = sizeof(*cdata) + header.length;
+	ret = sof_ipc4_set_get_bytes_data(sdev, scontrol, true, true);
+	if (!ret)
+		scontrol->size = sizeof(*cdata) + header.length;
 
-	return sof_ipc4_set_get_bytes_data(sdev, scontrol, true, true);
+	return ret;
+
+free_new_data:
+	kfree(new_data);
+	return ret;
 }
 
 static int _sof_ipc4_bytes_ext_get(struct snd_sof_control *scontrol,
-- 
2.34.1

