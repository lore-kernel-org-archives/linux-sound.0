Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707794;
	b=hhvnmKQxZ6Ttvx/4HS5KTh92hi6IOyqtKOSVnvCBA+KdWJn4FcC0Ksbaubo3wlXWCh+q
	 aGdSGTsexqgoEshSXzGnYCJanuhX4JMNKtRsRhh7HI1J2uZ0+PZDzvP3lkVvbDhgvVViA
	 U+j/U2dh+0dZT7psLUjrU6UWTUs6G2jEBH1s2ZWJ8G8W+EMleaAzHekOkkhKIgRiA8o0L
	 Yez6GLs/Aj6q+5xt7fJ1DM3DSyhRVWQ05svSw/LnD8c35mTsIY1w4qP5HPwDNuIWS9T/C
	 dW5NulDdo9b1AkmGmbiPj8IXHMtrD79vkrfZHfbTUOH8jZGm3wUO+OT0/8ynQ4WPhVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uO6yPtAk/rM5xwQPUeXcqDuNJyHF02Kj80eAEze/BKw=;
	b=ku7FUzupJZ/6SAEDWbgoBRRrCSlZqVb3WpKEWxcnKcdNK0MCPZCQzYgkhQvWcWzV7bVS
	 dr5nGs/0/rbesljQ1+Qq7G3hcv/UuYWWPqj5Rj2CLKmLWjhvzHUgqMtRdrKE8Nq8i9C7b
	 9laW0rQ9f71sfDq9L/YuE0AN1jb8GfjrzmZZtRbhri/bv/293Tmw6KEYlwNtQhNK24sJB
	 5ndqYXd8cWMXKTwTwlMURaAWaxm/BV63x3GlNMpZQgj2yoaN4gt1qRPNXjp4l524rrgD4
	 RJzuCVekCoZRZZUC3fs6/iXQpuVfH1ud+wrnhbuMo2JQqRGo1xOYmWi0rVOo6lX0cAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SbvMOX7D;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CE3606A31F;
	Thu, 31 Dec 2026 09:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SbvMOX7D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=uO6yPtAk/rM5xwQPUeXcqDuNJyHF02Kj80eAEze/BKw=;
	b=SbvMOX7DjNEoRFAmJbLZl5Rw+41l6C/+vGePStc8TTCIPe4DlRv1QaTqGq7tWD
	59v6WZZUbmx+BK8fs95r5WvTzktN4bFbWOSLGxZPAPpUWqkijlWOfXTpCGHa6nj+
	524gAhzszTmvrUd/QcURFKgYrbACdlN5WEPd933XTRULo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wA3O5ApGjZrPNkOSg--.39760S2;
	Thu, 31 Dec 2026 17:02:33 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: =?UTF-8?q?Amadeusz=20S=C5=82awi=C5=84ski?= <amade@asmblr.net>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: topology: validate standard kcontrol ops against header type
Date: Thu, 31 Dec 2026 17:02:32 +0800
Message-ID: <20261231090232.2925015-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wA3O5ApGjZrPNkOSg--.39760S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF15Ar17Kr4kWryfXr1rtFb_yoWrAF1rpF
	W0q3y3Gr4UXr43AanxtF1ruF1a9as3Cr9rGrZI93sIvF4aq348WFWDJ345KF13KryY9r97
	XFWDXr4rGF4qy37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTlksUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gn4SWs2GimJKgAA3b

Commit 758beab02529 ("ASoC: topology: Create kcontrols based on their
type") dispatches kcontrol allocation on hdr->type.
soc_tplg_kcontrol_bind_io() and driver control_load callbacks still pick
handlers from hdr->ops without checking that standard ops match
hdr->type.

A malformed topology file can pair SND_SOC_TPLG_TYPE_MIXER with
SND_SOC_TPLG_CTL_BYTES and TLV flags. soc_tplg_kcontrol_bind_io() then
casts struct soc_mixer_control to struct soc_bytes_ext and maps hdr to
struct snd_soc_tplg_bytes_control via container_of(). The reverse
mismatch pairs SND_SOC_TPLG_TYPE_BYTES with mixer or enum ops, causing
sof_control_load() to write dobj->private past struct soc_bytes_ext.

Validate hdr->ops.info against hdr->type before the TLV bytes path,
which leaves hdr->ops.get and hdr->ops.put unset (0). Validate
hdr->ops.get and hdr->ops.put before non-TLV binding. Accept
driver-registered IDs in tplg->io_ops and reject all other unrecognized
IDs so new standard SND_SOC_TPLG_* types must be added explicitly.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 758beab02529 ("ASoC: topology: Create kcontrols based on their type")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Drop Cc: stable@vger.kernel.org as requested by Amadeusz Sławiński.
- Return false for unrecognized op IDs in soc_tplg_kcontrol_op_valid()
  instead of true, while explicitly allowing driver-registered
  tplg->io_ops IDs (used by AVS, SOF, and QCOM AudioReach) and keeping
  hdr->ops.get/put unchecked on the TLV bytes path where they are 0.
- v1: https://lore.kernel.org/r/20261230070053.2570788-1-zihengw03@163.com

 sound/soc/soc-topology.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/sound/soc/soc-topology.c b/sound/soc/soc-topology.c
index 4024a3899e0b..34de6592de8c 100644
--- a/sound/soc/soc-topology.c
+++ b/sound/soc/soc-topology.c
@@ -149,6 +149,37 @@ static const struct snd_soc_tplg_kcontrol_ops io_ops[] = {
 		snd_soc_dapm_put_pin_switch, snd_soc_dapm_info_pin_switch},
 };
 
+static bool soc_tplg_kcontrol_op_valid(const struct soc_tplg *tplg,
+				       u32 type, u32 op_id)
+{
+	int i;
+
+	switch (op_id) {
+	case SND_SOC_TPLG_CTL_VOLSW:
+	case SND_SOC_TPLG_CTL_VOLSW_SX:
+	case SND_SOC_TPLG_CTL_VOLSW_XR_SX:
+	case SND_SOC_TPLG_CTL_RANGE:
+	case SND_SOC_TPLG_CTL_STROBE:
+	case SND_SOC_TPLG_DAPM_CTL_VOLSW:
+	case SND_SOC_TPLG_DAPM_CTL_PIN:
+		return type == SND_SOC_TPLG_TYPE_MIXER;
+	case SND_SOC_TPLG_CTL_ENUM:
+	case SND_SOC_TPLG_CTL_ENUM_VALUE:
+	case SND_SOC_TPLG_DAPM_CTL_ENUM_DOUBLE:
+	case SND_SOC_TPLG_DAPM_CTL_ENUM_VIRT:
+	case SND_SOC_TPLG_DAPM_CTL_ENUM_VALUE:
+		return type == SND_SOC_TPLG_TYPE_ENUM;
+	case SND_SOC_TPLG_CTL_BYTES:
+		return type == SND_SOC_TPLG_TYPE_BYTES;
+	default:
+		for (i = 0; i < tplg->io_ops_count; i++) {
+			if (tplg->io_ops[i].id == op_id)
+				return true;
+		}
+		return false;
+	}
+}
+
 struct soc_tplg_map {
 	int uid;
 	int kid;
@@ -466,8 +497,12 @@ static int soc_tplg_kcontrol_bind_io(struct snd_soc_tplg_ctl_hdr *hdr,
 {
 	const struct snd_soc_tplg_kcontrol_ops *ops;
 	const struct snd_soc_tplg_bytes_ext_ops *ext_ops;
+	u32 type = le32_to_cpu(hdr->type);
 	int num_ops, i;
 
+	if (!soc_tplg_kcontrol_op_valid(tplg, type, le32_to_cpu(hdr->ops.info)))
+		return -EINVAL;
+
 	if (le32_to_cpu(hdr->ops.info) == SND_SOC_TPLG_CTL_BYTES
 		&& k->iface & SNDRV_CTL_ELEM_IFACE_MIXER
 		&& (k->access & SNDRV_CTL_ELEM_ACCESS_TLV_READ
@@ -514,6 +549,10 @@ static int soc_tplg_kcontrol_bind_io(struct snd_soc_tplg_ctl_hdr *hdr,
 		return 0;
 	}
 
+	if (!soc_tplg_kcontrol_op_valid(tplg, type, le32_to_cpu(hdr->ops.get)) ||
+	    !soc_tplg_kcontrol_op_valid(tplg, type, le32_to_cpu(hdr->ops.put)))
+		return -EINVAL;
+
 	/* try and map vendor specific kcontrol handlers first */
 	ops = tplg->io_ops;
 	num_ops = tplg->io_ops_count;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

