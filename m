Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796790891;
	b=gJmdM5F1sgzfWJ3o0XNFS1BNw6MYG6mlNDM+3yH4fzB4fpXycfYX66dThf+6LO87JMAR
	 8e4syBnHeR0WbDxtCNjZTD4jAPFD6C4/UbXkeNNJ96zwm0UN4ZYqHHeTYMQqlRC59tAXM
	 IplWDL9Lc9hVnQpikOh3BoUo78B5fjm9gDjNCQUH3Tw4HHiG1jwUj0bUnPo/aKuLMaYTg
	 QYsYhPVTVR+WtOUGS2TzEXVyQFeCLvZVF3EN3FKjgD8PCr5Ynbi4CYZcZJbJ3p4batVq3
	 bca274Y+Yud/8yxzbmzd3WasE3x1HDYC2vK9yIBMKXagl2f2NQD0UML9lS2c+MrdxIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=gF/Oic3EAXXQN+20zJhV7Uwg+r4lC4D7AfWce7ZESg8=;
	b=FfPUS81s+5NleUzW3YWAqw8kWYaF9BrYpJ/t0h0Pu5FKW3yq5b/be1GWvc7Mgvj7m5SG
	 0kXfydaXJ3U3rHuLTqXSwm9ZaH959rtCJOoVqzUmIn/mVVtmiCGRwUa8xEMPRgcOir+aC
	 eaf5Eq95R2C36iIOV2xMnwWXmv/RQpAoTXJy8YFMXZ0hIvAu9931rclCSGNfos+mMuA38
	 FVCufVNDvLpCp2E1v+2fXiJgG8EukLguygdtqHogx5Yp4vzV0PTZPh1ALRkRtmTeGYZ6d
	 m39ZFi/ZdAOCjalUFq6QbyXecWuo4sjzGm8PlrR18q3D/XdtvGHkK5O4DVKguKgWAWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=WITRBorH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAC9606A68D;
	Wed,  9 Dec 2026 04:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=WITRBorH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796790891;
	b=FbfAK5oYw74zC+j8zJn1f7QmsUsQsyGAWWNU8QBiO2SJ8nKHxzTlR7Zj4u0VxX4plQBS
	 wkXXVPfmO4Gabpd20QoYQJFL76NrO7h2ka5uJEetQbJEhKYCzRfzFRFgXVeSgUyU6XBUF
	 YIpZF83uPzmdXu/6aZ+K1xwCsVj0gB6Z0Fg9mMAbP51CtjtV/9/s0hQCzXiT1L0gPeA0N
	 9eHgJbPJD3LunK5l59nzdrhx79bQEJATrncQJnuJYzsv4g8S4pESTXXPMtjWnqY9pAlJl
	 gZJjq2wiGoftopAOcBsehlzTKeRKd1M/dDF3NoocvRQPppPQCP2T2QU1SL+KcgnuOUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796790891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=gF/Oic3EAXXQN+20zJhV7Uwg+r4lC4D7AfWce7ZESg8=;
	b=WQZrWoC18/yTSxTlfNK8c/QK9eDhyRrrv4+LqhL27KywnB/MuTK/8Uqr0+nJOZomlcHR
	 NTanQEnuOyXGFyl6nZ4WJqrvnrxRl3bA7NUQhfyZ9PYfo2qGRRbKpjO4A46csHaJ+tBW4
	 eNF7qb/jpOYHn/8hvQkUdMI3RH6NVDwzXJ9060+3BqnJ+its6o/ilwCcyKM1j806wzj00
	 p+cT3122toAyeCStTYY753LDP+mjq3BTJg8xkWzmgwjyoUvxy8pkTt90I+OEfeFDSnJXB
	 C6dZaye6u/hw0uKM4vojnzbfbcG1jWQQZmXtUJzQMDILaYYLy4/oHeFnTYLeK5MdZWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E7881F00A06;
	Wed,  9 Dec 2026 04:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796790890; bh=gF/Oic3EAXXQN+20zJhV7Uwg+r4lC4D7AfWce7ZESg8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WITRBorHFDo4SoRCra50/ofdE/y7+slNPnr9XGvyeJSjMz+UpiktUdLUgKmXr+xv/
	 UYhfDy3tTkrd2L0zsXYAEu5K/jwm0+KTG7SKShklXIl0SYHeDdrmISj2kg0BCni3E7
	 hUeZ2mK4T+AOjxNqIVJfnQaD5Kl2oAjkZN6K7sTw=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1DDB51706;
	Wed,  9 Dec 2026 04:34:48 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Wed, 09 Dec 2026 12:34:46 +0800
Subject: [PATCH RFC 2/3] ALSA: usb-audio: allow overriding mixer volume
 minima
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-sound-rfc-v1-2-da82e842da35@linux.dev>
References: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
In-Reply-To: <20261209-sound-rfc-v1-0-da82e842da35@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796790887; l=5593;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=rN9Wajs3zOnY9vhogFGsPU8z/poq+s7dRI+BuCF3jeo=;
 b=2vAc+qHQmZcfMX9PSRcyd9v4G3y7gwE+nkFCIOP/+KZ9Il5oLOOwSGm62VP+VLZvznYtPFEkw
 EEIhFOEHPQjC8UQixT9VJHN046OQfIg53/YW5Tg62gWZmnPTpp6mq7D
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

Some USB audio devices mute the output over several volume steps even
though these settings are advertised as part of the valid range. Such
devices need a device-specific range quirk to make the hardware volume
control usable at low levels.

Add a mixer_range module parameter to override the minimum of a Feature
Unit volume control. Match the USB ID, AudioControl interface and unit
ID instead of relying on the device probe order or ALSA control name.
Accept multiple entries so that a single module can handle multiple
controls and devices.

Apply the override after the built-in range quirks and before computing
the dB range. Ignore values outside the reported range or misaligned
with the mixer resolution.

This allows users to test and report corrected ranges without having to
rebuild the driver or disable the hardware mixer altogether.

Assisted-by: Codex:gpt-6.2
Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 sound/usb/mixer.c | 114 +++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 113 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 5cb16cf150bf..85effc075073 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -29,8 +29,10 @@
 
 #include <linux/bitops.h>
 #include <linux/init.h>
+#include <linux/kstrtox.h>
 #include <linux/list.h>
 #include <linux/log2.h>
+#include <linux/moduleparam.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/usb.h>
@@ -52,6 +54,71 @@
 
 #define MAX_ID_ELEMS	256
 #define MAX_UNIT_DEPTH	16
+#define MAX_MIXER_RANGES	32
+
+struct usb_mixer_range {
+	u32 usb_id;
+	u8 iface;
+	u8 unit;
+	s16 min;
+};
+
+static struct usb_mixer_range mixer_range[MAX_MIXER_RANGES];
+static unsigned int num_mixer_ranges;
+
+static int param_set_mixer_range(const char *val, const struct kernel_param *kp)
+{
+	struct usb_mixer_range *range = kp->arg;
+	char buf[sizeof("ffff:ffff:255:255:min=-32768\n")];
+	char *p = buf, *field;
+	u16 vid, pid;
+	u8 iface, unit;
+	s16 min;
+
+	if (strscpy(buf, val, sizeof(buf)) < 0)
+		return -EINVAL;
+
+	field = strsep(&p, ":");
+	if (!field || kstrtou16(field, 16, &vid))
+		return -EINVAL;
+	field = strsep(&p, ":");
+	if (!field || kstrtou16(field, 16, &pid))
+		return -EINVAL;
+	field = strsep(&p, ":");
+	if (!field || kstrtou8(field, 10, &iface))
+		return -EINVAL;
+	field = strsep(&p, ":");
+	if (!field || kstrtou8(field, 10, &unit) || !unit)
+		return -EINVAL;
+	if (!p || !strstarts(p, "min=") || kstrtos16(p + 4, 10, &min))
+		return -EINVAL;
+
+	range->usb_id = USB_ID(vid, pid);
+	range->iface = iface;
+	range->unit = unit;
+	range->min = min;
+	return 0;
+}
+
+static int param_get_mixer_range(char *buffer, const struct kernel_param *kp)
+{
+	const struct usb_mixer_range *range = kp->arg;
+
+	return scnprintf(buffer, sizeof("ffff:ffff:255:255:min=-32768\n"),
+			 "%04x:%04x:%u:%u:min=%d\n",
+			 USB_ID_VENDOR(range->usb_id), USB_ID_PRODUCT(range->usb_id),
+			 range->iface, range->unit, range->min);
+}
+
+static const struct kernel_param_ops param_ops_mixer_range = {
+	.set = param_set_mixer_range,
+	.get = param_get_mixer_range,
+};
+
+#define param_check_mixer_range(name, p) __param_check(name, p, struct usb_mixer_range)
+
+module_param_array(mixer_range, mixer_range, &num_mixer_ranges, 0444);
+MODULE_PARM_DESC(mixer_range, "Override USB mixer ranges (VID:PID:IFACE:UNIT:min=VALUE)");
 
 struct usb_audio_term {
 	int id;
@@ -1309,6 +1376,46 @@ static void volume_control_quirks(struct usb_mixer_elem_info *cval,
 	}
 }
 
+static void apply_mixer_range_override(struct usb_mixer_elem_info *cval,
+				       struct snd_kcontrol *kctl,
+				       int reported_min, int reported_max)
+{
+	struct usb_mixer_interface *mixer = cval->head.mixer;
+	struct snd_usb_audio *chip = mixer->chip;
+	int max = min(reported_max, cval->max);
+	unsigned int i;
+
+	if (cval->control != UAC_FU_VOLUME || cval->val_type != USB_MIXER_S16)
+		return;
+
+	/* The last matching entry takes precedence. */
+	for (i = num_mixer_ranges; i > 0; i--) {
+		const struct usb_mixer_range *range = &mixer_range[i - 1];
+
+		if (range->usb_id != chip->usb_id ||
+		    range->iface != mixer_ctrl_intf(mixer) ||
+		    range->unit != cval->head.id)
+			continue;
+
+		if (range->min < reported_min || range->min >= max ||
+		    cval->res <= 0 || (range->min - reported_min) % cval->res) {
+			usb_audio_warn(chip,
+				       "%d:%d: ignoring %s minimum override %d (range %d/%d/%d)\n",
+				       cval->head.id, mixer_ctrl_intf(mixer),
+				       kctl->id.name, range->min, reported_min, max,
+				       cval->res);
+			return;
+		}
+
+		usb_audio_info(chip, "%d:%d: overriding %s minimum from %d to %d\n",
+			       cval->head.id, mixer_ctrl_intf(mixer), kctl->id.name,
+			       cval->min, range->min);
+		cval->min = range->min;
+		cval->max_exposed = 0;
+		return;
+	}
+}
+
 /* forcibly initialize the current mixer value; if GET_CUR fails, set to
  * the minimum as default
  */
@@ -1473,8 +1580,13 @@ static int get_min_max_with_quirks(struct usb_mixer_elem_info *cval,
 		cval->initialized = 1;
 	}
 
-	if (kctl)
+	if (kctl) {
+		int reported_min = cval->min;
+		int reported_max = cval->max;
+
 		volume_control_quirks(cval, kctl);
+		apply_mixer_range_override(cval, kctl, reported_min, reported_max);
+	}
 
 	/* USB descriptions contain the dB scale in 1/256 dB unit
 	 * while ALSA TLV contains in 1/100 dB unit

-- 
2.56.1


