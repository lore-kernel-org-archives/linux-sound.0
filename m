Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390755;
	b=kmyMUVQDsHbOfgnKpeUpc8IvaekVJz2ySJAHuo740m7hvqg2jJ0H9n/K9kMwyEa+hpDQ
	 FhyeHvuPiSu5yWVOG+62SaJ+c+zl0TDWUX2Tobtkkq5F9LeFUnqVKnYM/ZfhpxT6gSLex
	 ZVTDaAaWs8QuKWVvpSRS8bMMAILvfmAjdHoqPGitlnleYMi9S5M3tuADDMKjXg1gq/Z4s
	 Lue/zkZmAKb7iczq8/X+9MIu7EEDOM5PD3MO678T3nrVo9kMGbHOyWZTyhaLl7ckBVVP+
	 2Bd+FyQq4u8inJtSlN99tzX6Jq1upSovCLf1Jgb7mMdczLSVWu3/56Nkx7khI/y5bGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UlNzv9h8Eo4/wTz6FUuZLnLHhM5EtHDW9RaNVujuQo8=;
	b=s5XUo7Kf4HIVLy4PBpHnczTdPVzAaol8k9K78XRfe1t77BatpRqM77HyNPSypHqyezZx
	 fG2P5Kvziz9afjIjcZ8KMO/GEjlm8qa4DyYZcRmRLbuAD4u+px42oVq/7LNn1PXTuebmM
	 6DuM++bFI1EH4J/EaPuh4KSNpZewDD+2aOLaVwJku4KMpix9B6L5QaBZBT+oNr36YdAx8
	 9204ZKjcFQtNnIymLsDPIRKqVUg7nhbNzvpqR1VGb2c3s738171lhWfTZKul5SSieeMdG
	 +kHmCN+3+CmnfTx/zohnidWe2+bnD/gZEe7PBWWgVIAR5MwE6yvKP250s350Ql44quA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXgx63SB;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7609606A336
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7609606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXgx63SB
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4cd576f2aso13883567b3.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390754; x=1797995554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlNzv9h8Eo4/wTz6FUuZLnLHhM5EtHDW9RaNVujuQo8=;
        b=JXgx63SBGI3MKVD4ABbetusBw+Ba5fRzwzXOUbiANBYk2QQeYHidsaCMi4BdXZG3H9
         bnz6/MjhPga8HoB/yRZWqj+7PiHrYao1qLo41a6QLYbqbFbg5FYQeywwZIw2EaKROP6g
         KEL4HOJiUca1T2iR4b3H+f2kBwa8R0trv3rVYScopp7de9OyJnSt/9ZRVi33n0zAQsZ1
         OBxNBxDm/Io4xVyPB6FRXDyky9qQOR/WtFJqgbhJyBAyd71rrc1Bljxn7DrlENa/8nJW
         v2xvXAK+rn1kCmf3I1ZYytXhbrUl8sk1lIjbmdQOAd5i7nM/0OTfO9SkAk2Lf1DFUH/1
         fZ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390754; x=1797995554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlNzv9h8Eo4/wTz6FUuZLnLHhM5EtHDW9RaNVujuQo8=;
        b=lOhQKw/z5lwgiPw9VDc+KQKDzk7+Pj9LARJKNumFjY5T47QnFQUeaIx0dq/qlyBjNO
         qZT9uwt0hrQauE29eU/qY8zFHQSUuReCaRA+3YPnZzzJSAK4gLDdAcGzycQzVrSnekCp
         M4vcvs4Q213c0fVFhI5H9LLgYAp4SdD1S04VcL1na2XBzLcvV+IbjHhPj/9Vcxq20d9E
         dWk3cnIZ3kho3SqggebYx9WwD5QQxnl67xwLbelZvwGrKbmHujVhmL3OVJ0RoNkNMt9P
         +yUzZQZ28gdAA7/hv2IzeB4DKHu0aQHX+F/MWdiYgQWI/tRWkygAgto/ov/BlxBueArk
         x07Q==
X-Forwarded-Encrypted: i=1; AL+hErF+qLfzjEgOB5+9ZsU+yJLp8Xa25AU4A7n18ljJ0MS+cCAx3Ve0DyGh637S2X2HhqEZt0XMqhouJEbDug==@vger.kernel.org
X-Gm-Message-State: AB4q+uHISsozs5MRz+A6E9Hf1wbJTDtxW7V8wqyZyLq0k45KCzhDS/DE
	DvEhNB/+b4UvOfr5wwAWyCEyLhwWOcf2QV22KYbXbUqCsMTlLJ5vNu+n
X-Gm-Gg: AZFdTZf3pB96WyrAWwsV+SojNZt9F2RDaRnBR/b8RtS3Ow+x0mdB8ZetEAuxaRaEwpx
	Qojul2jurg0GtivROotegZ6Vd+xdedsqvtwoLtCS7R5zklsQ2jTP+RaJ7qW3d//dLlu2bOR1pSE
	flbD/dlHGmOcFANDtD80ngCVkKwrPmQpbJKP/CsvNvqV1tQbC5O0pua+XBBqC8CgW/ermZMADJ8
	HvZbiN4/QiBpLd4C9NVvYaEfnzTL8NdgbUpVlncCjmDi1IzaXmduYdDneDlz2sMIK8JMOOUx408
	YZHz/xRifbwijN5ro8vxVv/ZKyPQFIS7eDTVsY10MNjgFcLOqH79K13xkm1NoX7Bou2XGOenM4Q
	ObMiIIK99qqfVH8wiRHan50Upqm9mTH3z+9BzPqb4a1lDYSnbluL4sZDUqxB4wkmCYe6WkzowWY
	D1msdx1TcCz7H1OuxqGwvKU/zg2aQ+wZYQmmSbSserOBAfEbANQOpOnskhl9IU7S7ZwaXih/a47
	GHHHrtEYZmGEn1fEXh8O4ZaJDPD1P0GKjCG1br6BxKXxWkw1Zof/kTVj581TKz6RagSxz/S1bKL
	ZsQ0HT4Hz13COt+u2t/H0TMl9dE/1TAXJTQlhyn0m0wkz3aNXWocdGSQcDux+gcz0RxosNgKQBp
	zoepH5zrxBwMfB80ZZWIAsMyTrOuPZEmiGqxFqKbNIbWlI07KInTgEp/M6gVjyp7DjEuImNpdyx
	+zG6sZBqo=
X-Received: by 2002:a05:690c:6893:b0:8b0:d3c7:52e9 with SMTP id 00721157ae682-8b7bf25c23cmr3122637b3.36.1797390753445;
        Tue, 15 Dec 2026 19:12:33 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:12:32 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 01/13] ALSA: jockey3: Add probe skeleton for Reloop Jockey 3 DJ controllers
Date: Tue, 15 Dec 2026 23:12:02 -0400
Message-ID: <20261216031214.1454822-2-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216031214.1454822-1-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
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

Add the start of a driver for the Reloop Jockey 3 Master Edition and
Reloop Jockey 3 Remix USB DJ controllers.

These devices are not USB Audio Class compliant. They use a proprietary
Ploytec framing protocol, which needs handling beyond what the existing
quirk mechanisms can express, so the driver lives in its own directory
rather than extending usb-audio.

This first patch binds to the device and brings it up, and nothing more:

 - match the two device IDs and validate the three bulk endpoints;
 - claim interface 1, which owns the capture endpoint;
 - run the Ploytec initialization handshake over EP0 and report the
   firmware version;
 - register a sound card that has no PCM or MIDI devices yet.

The card is created with snd_card_new() and released with
snd_card_free_when_closed(), so an unplug never waits for userspace to
close the card. The "Resource lifetime" comment describes the resulting
split between disconnect and the deferred free.

ploytec_proto.c holds the EP0 protocol helpers. They are kept apart from
the ALSA glue because the protocol is common and can be shared with
other Ploytec-based devices. The alt 0 bounce in
ploytec_initialize_device() gets its caller when rate switching is
added.

Streaming, PCM, MIDI and power management follow in the next
patches.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 MAINTAINERS                       |   7 +
 sound/usb/Kconfig                 |   1 +
 sound/usb/Makefile                |   1 +
 sound/usb/jockey3/Kconfig         |  15 +
 sound/usb/jockey3/Makefile        |   3 +
 sound/usb/jockey3/jockey3.c       | 518 ++++++++++++++++++++++++++++++
 sound/usb/jockey3/ploytec_proto.c | 201 ++++++++++++
 sound/usb/jockey3/ploytec_proto.h |  55 ++++
 8 files changed, 801 insertions(+)
 create mode 100644 sound/usb/jockey3/Kconfig
 create mode 100644 sound/usb/jockey3/Makefile
 create mode 100644 sound/usb/jockey3/jockey3.c
 create mode 100644 sound/usb/jockey3/ploytec_proto.c
 create mode 100644 sound/usb/jockey3/ploytec_proto.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 80912177a33aa..75415fd605c9a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23707,6 +23707,13 @@ F:	Documentation/devicetree/bindings/regmap/
 F:	drivers/base/regmap/
 F:	include/linux/regmap.h
 
+RELOOP JOCKEY 3 DJ CONTROLLER DRIVER
+M:	Frank van de Pol <fvdpol@gmail.com>
+L:	linux-sound@vger.kernel.org
+S:	Maintained
+W:	https://github.com/fvdpol/alsa-jockey3
+F:	sound/usb/jockey3/
+
 REMOTE PROCESSOR (REMOTEPROC) SUBSYSTEM
 M:	Bjorn Andersson <andersson@kernel.org>
 M:	Mathieu Poirier <mathieu.poirier@linaro.org>
diff --git a/sound/usb/Kconfig b/sound/usb/Kconfig
index b4588915efa11..d7edfbaf099be 100644
--- a/sound/usb/Kconfig
+++ b/sound/usb/Kconfig
@@ -205,6 +205,7 @@ config SND_USB_AUDIO_QMI
 	  will be called snd-usb-audio-qmi.
 
 source "sound/usb/line6/Kconfig"
+source "sound/usb/jockey3/Kconfig"
 
 endif	# SND_USB
 
diff --git a/sound/usb/Makefile b/sound/usb/Makefile
index 5b511b513bb50..54d8bc429450a 100644
--- a/sound/usb/Makefile
+++ b/sound/usb/Makefile
@@ -39,3 +39,4 @@ obj-$(CONFIG_SND_USB_US122L) += snd-usbmidi-lib.o
 
 obj-$(CONFIG_SND) += misc/ usx2y/ caiaq/ 6fire/ hiface/ bcd2000/ qcom/
 obj-$(CONFIG_SND_USB_LINE6)	+= line6/
+obj-$(CONFIG_SND_USB_JOCKEY3) += jockey3/
diff --git a/sound/usb/jockey3/Kconfig b/sound/usb/jockey3/Kconfig
new file mode 100644
index 0000000000000..5714f46c57de3
--- /dev/null
+++ b/sound/usb/jockey3/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config SND_USB_JOCKEY3
+	tristate "Reloop Jockey 3 support"
+	help
+	  Say Y here to include support for the Reloop Jockey 3 DJ controllers.
+	  These devices utilize a non-standard, proprietary Ploytec USB
+	  protocol.
+
+	  Supported devices:
+
+	    * Reloop Jockey 3 Master Edition
+	    * Reloop Jockey 3 Remix
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called snd-reloop-jockey3.
diff --git a/sound/usb/jockey3/Makefile b/sound/usb/jockey3/Makefile
new file mode 100644
index 0000000000000..4a3d02b7176e0
--- /dev/null
+++ b/sound/usb/jockey3/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+obj-$(CONFIG_SND_USB_JOCKEY3) += snd-reloop-jockey3.o
+snd-reloop-jockey3-y := jockey3.o ploytec_proto.o
diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
new file mode 100644
index 0000000000000..f6473ff7b32de
--- /dev/null
+++ b/sound/usb/jockey3/jockey3.c
@@ -0,0 +1,518 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ *   ALSA driver for Reloop Jockey 3 devices
+ *
+ *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
+ */
+
+#include <linux/types.h>
+#include <linux/module.h>
+#include <linux/usb.h>
+#include <linux/delay.h>
+#include <linux/bitops.h>
+#include <linux/mutex.h>
+#include <linux/cleanup.h>
+#include <sound/core.h>
+#include <sound/initval.h>
+#include "ploytec_proto.h"
+
+#define RELOOP_VENDOR_ID         0x200c
+#define RELOOP_JOCKEY3_ME_PID    0x1019
+#define RELOOP_JOCKEY3_REMIX_PID 0x1037
+
+enum { JOCKEY3_ME, JOCKEY3_REMIX };
+#define CARD_NAME "Reloop Jockey 3"
+
+/* Human-readable edition name for a usb_device_id.driver_info value. */
+static const char *jockey3_model_name(int model)
+{
+	switch (model) {
+	case JOCKEY3_ME:
+		return "Master Edition";
+	case JOCKEY3_REMIX:
+		return "Remix";
+	default:
+		return "Unknown";
+	}
+}
+
+static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
+static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;
+static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;
+
+module_param_array(index, int, NULL, 0444);
+MODULE_PARM_DESC(index, "Index value for " CARD_NAME " soundcard.");
+module_param_array(id, charp, NULL, 0444);
+MODULE_PARM_DESC(id, "ID string for " CARD_NAME " soundcard.");
+module_param_array(enable, bool, NULL, 0444);
+MODULE_PARM_DESC(enable, "Enable " CARD_NAME " soundcard.");
+
+/**
+ * DOC: Reverse-engineering references
+ *
+ * Comments below cite documents by paths beginning "re/". Those are the
+ * reverse-engineering notes this driver was derived from -- USB protocol
+ * analysis, vendor trace comparisons and the experiments behind several of the
+ * timing constants. They are not part of the kernel tree: they live in the
+ * driver's development repository, linked from its MAINTAINERS entry.
+ */
+
+/**
+ * DOC: Device model
+ *
+ * The Reloop Jockey 3 presents two USB interfaces and speaks a proprietary
+ * Ploytec protocol rather than USB Audio Class. Interface 0 is claimed by
+ * probe(); interface 1 is claimed explicitly, as it owns the capture endpoint.
+ * Three bulk endpoints carry everything:
+ *
+ * - EP 0x05 OUT: PCM playback, with the MIDI OUT byte stream multiplexed into
+ *   a reserved slot of every packet (see PLOYTEC_MIDI_OUT_OFFSET)
+ * - EP 0x86 IN:  PCM capture
+ * - EP 0x83 IN:  MIDI input
+ */
+
+/**
+ * DOC: Resource lifetime
+ *
+ * The card is created with snd_card_new(), not snd_devm_card_new(), and
+ * released by jockey3_disconnect() with snd_card_free_when_closed(). A managed
+ * card would instead be freed from the devres unwind inside
+ * usb_unbind_interface(), where snd_card_free() blocks until userspace has
+ * closed every file descriptor on the card -- on an unplug that unwind runs on
+ * the USB hub work queue, so a single process holding the card open would
+ * stall hotplug for the whole hub. Every other USB sound driver in the tree
+ * avoids that the same way.
+ *
+ * That splits teardown in two, and the split is the thing to keep straight:
+ *
+ * - jockey3_disconnect(), for whichever interface goes first, does everything
+ *   that must happen while the device is still there: latch
+ *   JOCKEY3_FLAG_DISCONNECTED, release the other interface, and hand the card
+ *   to snd_card_free_when_closed().
+ *
+ * - jockey3_card_free(), reached through card->private_free once the last file
+ *   descriptor is closed, frees the transfer buffer and gives the card slot
+ *   back. It runs arbitrarily long after the disconnect and must attempt no
+ *   USB operation, though the objects themselves stay referenced until it
+ *   returns; see jockey3_free_resources().
+ *
+ * struct jockey3_chip lives in card->private_data, so it is freed with the
+ * card and outlives the USB binding.
+ *
+ * probe's error path performs the disconnect half by hand and ends the same
+ * way, with snd_card_free_when_closed(): a failing snd_card_register() may
+ * already have created the device nodes, so userspace can be holding the card
+ * open even there.
+ */
+
+/**
+ * struct jockey3_chip - per-device driver state
+ * @card: the ALSA card; read-only after probe
+ * @dev: the USB device; read-only after probe. Referenced for the chip's
+ *	lifetime, as @intf0 and @intf1 are, because the card can outlive the
+ *	unbind and usb_disconnect() would otherwise free them before
+ *	jockey3_free_resources() runs, which releases them.
+ * @intf0: interface 0, which the driver is bound to; read-only after probe
+ * @intf1: interface 1, claimed explicitly because it owns EP 0x86
+ * @flags: JOCKEY3_FLAG_* bits, atomic bitops
+ * @dev_idx: card slot held in jockey3_devices_used
+ */
+struct jockey3_chip {
+	struct snd_card *card;
+	struct usb_device *dev;
+	struct usb_interface *intf0;
+	struct usb_interface *intf1;
+	unsigned long flags;
+	unsigned int dev_idx;
+};
+
+static struct usb_driver jockey3_driver;
+
+/*
+ * Card index allocation. A plain incrementing counter would both race between
+ * concurrent probes and never reuse a slot, so after SNDRV_CARDS successful
+ * probes no further device could attach even if all of them had been unplugged.
+ */
+static DEFINE_MUTEX(jockey3_devices_mutex);
+static DECLARE_BITMAP(jockey3_devices_used, SNDRV_CARDS);
+
+/*
+ * jockey3_claim_slot() and jockey3_release_slot() are separate functions so
+ * that jockey3_probe(), which unwinds with goto, holds no scope-based cleanup
+ * of its own: the cleanup helpers and goto are not to be mixed in one function.
+ */
+
+/**
+ * jockey3_claim_slot - take the first enabled, unused card slot
+ *
+ * Return: the slot index, or -ENODEV if every enabled slot is in use.
+ */
+static int jockey3_claim_slot(void)
+{
+	unsigned int dev_idx;
+
+	guard(mutex)(&jockey3_devices_mutex);
+
+	for (dev_idx = 0; dev_idx < SNDRV_CARDS; dev_idx++) {
+		if (enable[dev_idx] && !test_bit(dev_idx, jockey3_devices_used)) {
+			__set_bit(dev_idx, jockey3_devices_used);
+			return dev_idx;
+		}
+	}
+	return -ENODEV;
+}
+
+static void jockey3_release_slot(unsigned int dev_idx)
+{
+	guard(mutex)(&jockey3_devices_mutex);
+	__clear_bit(dev_idx, jockey3_devices_used);
+}
+
+/* Chip flags */
+#define JOCKEY3_FLAG_DISCONNECTED	0
+
+static inline bool jockey3_is_disconnected(const struct jockey3_chip *chip)
+{
+	return test_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
+}
+
+static int jockey3_initialize_ploytec(struct jockey3_chip *chip, u32 *fw_version)
+{
+	int ret;
+
+	if (jockey3_is_disconnected(chip))
+		return -ENODEV;
+
+	ret = ploytec_initialize_device(chip->intf0, false, fw_version);
+	if (ret < 0) {
+		dev_err(&chip->intf0->dev, "Ploytec failed to initialize: %d\n", ret);
+		return ret;
+	}
+
+	dev_dbg(&chip->intf0->dev, "Ploytec initialized successfully\n");
+	return 0;
+}
+
+static int jockey3_initialize(struct jockey3_chip *chip, int model)
+{
+	int ret;
+	u32 fw_version = 0;
+
+	/*
+	 * Let the device finish booting before speaking to it.
+	 *
+	 * After a mains power cycle the Jockey 3 enumerates and answers control
+	 * transfers while its audio engine is still coming up. Initialize it in
+	 * that window and the engine never starts: every control transfer
+	 * succeeds, the rate reads back correctly, ALSA accepts playback, and the
+	 * device is silent -- capture returns bit-exact zero and nothing is
+	 * logged. A USB re-enumeration does not provoke it; only a real
+	 * power-off does, because the device is self-powered and a VBUS cut is
+	 * merely a cable unplug to it.
+	 *
+	 * The threshold is sharp: the device needs between 144 and 156 ms after
+	 * enumeration, below which the engine fails to start every time. 250 ms
+	 * rather than the smallest passing value, because the time this driver
+	 * otherwise takes to reach its first transfer is host-dependent, so a
+	 * value that only topped that up would erode on a faster machine.
+	 *
+	 * See re/usb/init_timing_comparison.md for the measurements.
+	 */
+	msleep(250);
+
+	/*
+	 * Retry a device that refuses, not one that has stopped answering:
+	 * ploytec_initialize_device() gives up after the first EP0 timeout, and
+	 * retrying here would spend that timeout ten times over in probe.
+	 */
+	for (int retry = 10; retry > 0; retry--) {
+		ret = jockey3_initialize_ploytec(chip, &fw_version);
+		if (ret == 0 || ploytec_ctrl_ep_unresponsive(ret))
+			break;
+		usleep_range(50000, 100000); /* Wait 50-100 ms before retrying */
+	}
+	if (ret < 0) {
+		dev_err(&chip->intf0->dev, "Failed to initialize Ploytec: %d\n", ret);
+		return ret;
+	}
+
+	/*
+	 * See ploytec_get_firmware() for the packing. 0 if the device refused the
+	 * request, which is not fatal and has been logged.
+	 */
+	if (fw_version)
+		dev_info(&chip->intf0->dev, CARD_NAME " %s Firmware 0x%02x v%d.%d.%d\n",
+			 jockey3_model_name(model),
+			 (fw_version >> 16) & 0xFF, (fw_version >> 8) & 0xFF,
+			 (fw_version >> 4) & 0x0F, fw_version & 0x0F);
+
+	return 0;
+}
+
+/*
+ * Free everything jockey3_probe() allocated into @chip, and give the card slot
+ * back. NULL-safe throughout, so it is correct at any point of a half-built
+ * probe as well as at the end of the device's life.
+ *
+ * One rule governs what may go in here, stemming from where it runs:
+ * card->private_free, i.e. after the last file descriptor on the card is
+ * closed, which on an unplug is arbitrarily long after jockey3_disconnect().
+ *
+ *  - No USB *operation* may be attempted. The objects are still allocated,
+ *    since jockey3_probe() references each and this function drops them, but
+ *    they are unbound by now and the hardware may be gone. Reading is safe,
+ *    talking is not. The dev_dbg(&chip->intf0->dev, ...) idiom is avoided too:
+ *    the interface is no longer ours, so the attribution would be wrong.
+ */
+static void jockey3_free_resources(struct jockey3_chip *chip)
+{
+	jockey3_release_slot(chip->dev_idx);
+
+	/* Last, reversing jockey3_probe(): everything above may read these. */
+	usb_put_intf(chip->intf1);
+	usb_put_intf(chip->intf0);
+	usb_put_dev(chip->dev);
+}
+
+static void jockey3_card_free(struct snd_card *card)
+{
+	jockey3_free_resources(card->private_data);
+}
+
+static bool jockey3_has_bulk_endpoint(struct usb_interface *intf, u8 ep_num, bool out)
+{
+	struct usb_host_interface *alts;
+	int i;
+
+	/*
+	 * Alt 1 only: it is the setting ploytec_initialize_device() selects
+	 * and the one the URBs run on. Alt 0 has no endpoints on this device,
+	 * so an endpoint found only there would pass a check over every
+	 * altsetting and then fail at URB submission.
+	 */
+	alts = usb_altnum_to_altsetting(intf, 1);
+	if (!alts)
+		return false;
+
+	for (i = 0; i < alts->desc.bNumEndpoints; i++) {
+		struct usb_endpoint_descriptor *epd = &alts->endpoint[i].desc;
+
+		if (out) {
+			if (usb_endpoint_is_bulk_out(epd) &&
+			    usb_endpoint_num(epd) == ep_num)
+				return true;
+		} else {
+			if (usb_endpoint_is_bulk_in(epd) &&
+			    usb_endpoint_num(epd) == ep_num)
+				return true;
+		}
+	}
+	return false;
+}
+
+static int jockey3_validate_endpoints(struct usb_interface *intf0, struct usb_interface *intf1)
+{
+	if (!jockey3_has_bulk_endpoint(intf0, PLOYTEC_EP_NUM_PCM_OUT, true) ||
+	    !jockey3_has_bulk_endpoint(intf0, PLOYTEC_EP_NUM_MIDI_IN, false)) {
+		dev_err(&intf0->dev, "Required bulk endpoints not found on Interface 0 (OUT: 0x%02x, IN: 0x%02x)\n",
+			PLOYTEC_EP_NUM_PCM_OUT, PLOYTEC_EP_NUM_MIDI_IN);
+		return -ENODEV;
+	}
+
+	if (!jockey3_has_bulk_endpoint(intf1, PLOYTEC_EP_NUM_PCM_IN, false)) {
+		dev_err(&intf0->dev, "Required bulk IN endpoint not found on Interface 1 (IN: 0x%02x)\n",
+			PLOYTEC_EP_NUM_PCM_IN);
+		return -ENODEV;
+	}
+	return 0;
+}
+
+static void jockey3_setup_card_names(struct jockey3_chip *chip, int driver_info)
+{
+	/*
+	 * card->driver is only char[16] and is what shows up as the card ID in
+	 * /proc/asound, so it holds a short model identifier rather than the
+	 * module name (which would be silently truncated).
+	 */
+	strscpy(chip->card->driver, "Jockey3", sizeof(chip->card->driver));
+	strscpy(chip->card->shortname, CARD_NAME, sizeof(chip->card->shortname));
+	strscpy(chip->card->mixername, CARD_NAME, sizeof(chip->card->mixername));
+
+	snprintf(chip->card->longname, sizeof(chip->card->longname),
+		 "%s %s at USB %s", CARD_NAME, jockey3_model_name(driver_info),
+		 dev_name(&chip->dev->dev));
+}
+
+static int jockey3_probe(struct usb_interface *intf, const struct usb_device_id *usb_id)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	struct usb_interface *intf1;
+	struct snd_card *card;
+	struct jockey3_chip *chip;
+	unsigned int dev_idx;
+	int ret;
+
+	if (intf->cur_altsetting->desc.bInterfaceNumber != 0)
+		return -ENODEV;
+
+	intf1 = usb_ifnum_to_if(dev, 1);
+	if (!intf1)
+		return -ENODEV;
+
+	ret = jockey3_validate_endpoints(intf, intf1);
+	if (ret < 0)
+		return ret;
+
+	ret = jockey3_claim_slot();
+	if (ret < 0)
+		return ret;
+	dev_idx = ret;
+
+	/*
+	 * Deliberately not snd_devm_card_new(); see DOC: Resource lifetime. What
+	 * the card needs until its last user is gone is freed from
+	 * card->private_free, set below.
+	 */
+	ret = snd_card_new(&intf->dev, index[dev_idx], id[dev_idx], THIS_MODULE,
+			   sizeof(struct jockey3_chip), &card);
+	if (ret < 0)
+		goto err_free_idx;
+
+	chip = card->private_data;
+	chip->dev_idx = dev_idx;
+
+	chip->card = card;
+	/*
+	 * The card outlives the unbind, so these pointers must too:
+	 * snd_card_free_when_closed() defers the release until userspace closes
+	 * the card, while usb_disconnect() device_unregister()s the interfaces
+	 * as soon as the device leaves.
+	 *
+	 * This keeps the memory valid, not the device usable -- the interfaces
+	 * are still unbound and every transfer through them fails.
+	 * JOCKEY3_FLAG_DISCONNECTED remains the thing to test.
+	 */
+	chip->dev = usb_get_dev(dev);
+	chip->intf0 = usb_get_intf(intf);
+	chip->intf1 = usb_get_intf(intf1);
+	chip->flags = 0;
+
+	/*
+	 * From here on every failure goes to err_free_card, and the card slot is
+	 * given back by jockey3_free_resources() rather than by err_free_idx.
+	 */
+	card->private_free = jockey3_card_free;
+
+	/* Interface 1 owns the capture endpoint (0x86) */
+	ret = usb_driver_claim_interface(&jockey3_driver, intf1, chip);
+	if (ret < 0)
+		goto err_free_card;
+
+	jockey3_setup_card_names(chip, usb_id->driver_info);
+
+	if (card->id[0] == '\0')
+		snd_card_set_id(card, "RJ3");
+
+	usb_set_intfdata(intf, chip);
+	ret = jockey3_initialize(chip, usb_id->driver_info);
+	if (ret < 0)
+		goto err_free_card;
+
+	ret = snd_card_register(card);
+	if (ret < 0)
+		goto err_free_card;
+
+	return 0;
+
+err_free_card:
+	/*
+	 * Same order as jockey3_disconnect(): latch DISCONNECTED, and only then
+	 * let go of interface 1 and the card. All of it is safe on a half-built
+	 * chip -- everything jockey3_free_resources() touches is NULL until it
+	 * is allocated.
+	 *
+	 * snd_card_free_when_closed() rather than snd_card_free(), as in
+	 * jockey3_disconnect(); see DOC: Resource lifetime.
+	 *
+	 * probe() owns the usb_device lock, as usb_driver_claim_interface()
+	 * requires, and every unbind takes the same lock (see
+	 * jockey3_disconnect()), so interface 1 cannot be unbound from sysfs
+	 * while this unwinds.
+	 */
+	usb_set_intfdata(intf, NULL);
+	set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags);
+	usb_driver_release_interface(&jockey3_driver, intf1);
+	snd_card_free_when_closed(card);
+	return ret;
+
+err_free_idx:
+	/* Only reached before the card exists */
+	jockey3_release_slot(dev_idx);
+	return ret;
+}
+
+static void jockey3_disconnect(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+	struct usb_interface *other;
+
+	/*
+	 * Latch DISCONNECTED first.
+	 *
+	 * The driver is bound to both interfaces, and either can be unbound
+	 * first: interface 1 goes alone on a sysfs unbind or a usbfs
+	 * DISCONNECT_CLAIM, and goes first when the driver is detached. Losing
+	 * either means the card is going away -- interface 1 owns the capture
+	 * endpoint -- so whichever disconnects first tears everything down and
+	 * releases the other. test_and_set_bit() picks it: the other's
+	 * disconnect, recursing from the release below, finds the bit set and
+	 * only clears its intfdata. probe's error path sets the bit itself
+	 * before it releases interface 1, for the same reason.
+	 */
+	if (chip && !test_and_set_bit(JOCKEY3_FLAG_DISCONNECTED, &chip->flags)) {
+		other = intf == chip->intf0 ? chip->intf1 : chip->intf0;
+
+		/*
+		 * Release the other interface here, not from card->private_free:
+		 * that runs when the last file descriptor is closed, by which time
+		 * usb_disconnect() may already have freed the interface.
+		 *
+		 * The two disconnects never overlap: every unbind of either
+		 * interface holds the usb_device lock. usb_disconnect() holds it
+		 * throughout, and a sysfs unbind or driver detach takes it first
+		 * because usb_bus_type sets need_parent_lock. So the other
+		 * interface's disconnect runs inside this call, and the chip is not
+		 * freed under it.
+		 */
+		usb_driver_release_interface(&jockey3_driver, other);
+
+		/*
+		 * snd_card_free_when_closed() disconnects the card now and frees
+		 * it once userspace has closed it, without blocking; see DOC:
+		 * Resource lifetime. @chip lives in card->private_data and may be
+		 * gone the moment this returns, so nothing below may touch it.
+		 */
+		snd_card_free_when_closed(chip->card);
+	}
+	usb_set_intfdata(intf, NULL);
+}
+
+static const struct usb_device_id jockey3_ids[] = {
+	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_ME_PID), .driver_info = JOCKEY3_ME },
+	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_REMIX_PID), .driver_info = JOCKEY3_REMIX },
+	{}
+};
+MODULE_DEVICE_TABLE(usb, jockey3_ids);
+
+static struct usb_driver jockey3_driver = {
+	.name = "snd-reloop-jockey3",
+	.probe = jockey3_probe,
+	.disconnect = jockey3_disconnect,
+	.id_table = jockey3_ids
+};
+
+module_usb_driver(jockey3_driver);
+
+MODULE_AUTHOR("Frank van de Pol <fvdpol@gmail.com>");
+MODULE_DESCRIPTION(CARD_NAME " ALSA Driver");
+MODULE_LICENSE("GPL");
diff --git a/sound/usb/jockey3/ploytec_proto.c b/sound/usb/jockey3/ploytec_proto.c
new file mode 100644
index 0000000000000..56041128d9733
--- /dev/null
+++ b/sound/usb/jockey3/ploytec_proto.c
@@ -0,0 +1,201 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ *   ALSA driver for Reloop Jockey 3 devices
+ *   Ploytec USB Protocol Handling
+ *
+ *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
+ */
+
+#include <linux/delay.h>
+#include "ploytec_proto.h"
+
+/*
+ * None of the helpers below validate @intf for NULL: callers own the chip's
+ * usb_interface for the entire time the PCM/rawmidi devices can be open, so
+ * it is always valid here.
+ *
+ * The transfer buffers are on the stack: usb_control_msg_send() and
+ * usb_control_msg_recv() copy through a buffer of their own.
+ */
+
+/**
+ * ploytec_ctrl_ep_unresponsive - Has the control endpoint stopped answering?
+ * @err: error returned by an EP0 control transfer
+ *
+ * Distinguishes a device that answered -- even to refuse -- from one whose
+ * control endpoint has gone silent. A STALL (-EPIPE) or a short reply
+ * (-EREMOTEIO) both mean live firmware: the transfer completed and the device
+ * drove the bus. A timeout or a transport-level error means EP0 itself is gone,
+ * and every further control transfer will only burn another
+ * PLOYTEC_CTRL_TIMEOUT_MS before failing the same way.
+ *
+ * The list is affirmative rather than an exclusion, so an unfamiliar error
+ * counts as "device still there" and a new class has to be added deliberately.
+ *
+ * Return: true if EP0 has stopped responding.
+ */
+bool ploytec_ctrl_ep_unresponsive(int err)
+{
+	switch (err) {
+	case -ETIMEDOUT:
+	case -ENODEV:
+	case -ESHUTDOWN:
+	case -ECONNRESET:
+	case -EPROTO:
+	case -EILSEQ:
+	case -ETIME:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/**
+ * ploytec_get_firmware - Read firmware version from the device
+ * @intf: USB interface
+ * @fw_version: Optional, set to the packed firmware/hardware version on success
+ *
+ * Performs a request to the device to retrieve the firmware and/or hardware version.
+ * Required as part of the handshake sequence regardless of whether the caller
+ * wants the value; pass @fw_version as NULL to discard it.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ploytec_get_firmware(struct usb_interface *intf, u32 *fw_version)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	u8 buf[3];
+	int ret;
+
+	ret = usb_control_msg_recv(dev, 0, PLOYTEC_REQ_FIRMWARE, PLOYTEC_REQ_FIRMWARE_TYPE, 0, 0,
+				   buf, 3, PLOYTEC_CTRL_TIMEOUT_MS, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * Three-byte reply: a suspected hardware revision, then the firmware
+	 * major and minor. See re/protocol_analysis.md.
+	 */
+	if (fw_version)
+		*fw_version = (buf[0] << 16) | (buf[1] << 8) | buf[2];
+	return 0;
+}
+
+/**
+ * ploytec_get_status - Read device status byte
+ * @intf: USB interface
+ * @status: Pointer to store the status byte
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ploytec_get_status(struct usb_interface *intf, u8 *status)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+
+	// Read Status (Request 0x49)
+	return usb_control_msg_recv(dev, 0, PLOYTEC_REQ_STATUS, PLOYTEC_REQ_STATUS_TYPE, 0, 0,
+				    status, 1, PLOYTEC_CTRL_TIMEOUT_MS, GFP_KERNEL);
+}
+
+/**
+ * ploytec_initialize_device - Perform Ploytec handshake sequence as observed in USB traces.
+ * @intf: USB interface
+ * @bounce_alt0: drive both interfaces to alt 0 before selecting alt 1, which
+ *	the vendors do only when changing the rate of a running device
+ * @fw_version: Optional, set to the packed firmware/hardware version on success
+ *
+ * Aborts early if EP0 stops responding, rather than continuing into the
+ * alt-setting sequence below; see the comment on the firmware read for why
+ * that distinction matters.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ploytec_initialize_device(struct usb_interface *intf, bool bounce_alt0, u32 *fw_version)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	const unsigned int halt_pipes[] = {
+		usb_rcvbulkpipe(dev, PLOYTEC_EP_NUM_PCM_IN),
+		usb_sndbulkpipe(dev, PLOYTEC_EP_NUM_PCM_OUT),
+		usb_rcvbulkpipe(dev, PLOYTEC_EP_NUM_MIDI_IN),
+	};
+	u8 status;
+	unsigned int i;
+	int ret;
+
+	/*
+	 * The vendors read the firmware version after power-up and the value
+	 * is unused here, but this is the sequence's first EP0 transfer and so
+	 * the last point at which the usb_set_interface() calls below can
+	 * still be avoided -- which is what makes its return load-bearing.
+	 * usb_set_interface() disables the interface's endpoints before it
+	 * sends SET_INTERFACE and does not re-enable them if that request
+	 * fails, so calling it on a device whose control endpoint has already
+	 * gone silent leaves every endpoint of interface 0 permanently
+	 * disabled and usb_submit_urb() returning -ENOENT until the device is
+	 * reset. A device that merely refuses the request is fine; one that
+	 * has stopped answering is not.
+	 */
+	ret = ploytec_get_firmware(intf, fw_version);
+	if (ret < 0) {
+		dev_warn(&intf->dev, "Firmware version read failed: %d\n", ret);
+		if (ploytec_ctrl_ep_unresponsive(ret))
+			return ret;
+	}
+
+	/*
+	 * Deactivate the audio interfaces before reactivating them, but only
+	 * when the device is already running. On a device that has just been
+	 * enumerated the interfaces are at alt 0 anyway, and neither vendor
+	 * driver touches alt 0 there. macOS does bounce on a rate change, and
+	 * takes interface 1 down first, which is the order used here.
+	 */
+	if (bounce_alt0) {
+		ret = usb_set_interface(dev, 1, 0);
+		if (ret < 0)
+			return ret;
+		ret = usb_set_interface(dev, 0, 0);
+		if (ret < 0)
+			return ret;
+
+		/* Give the hardware some time to respond, otherwise it might not be ready */
+		usleep_range(3000, 5000);
+	}
+
+	// Select Alt Setting 1 to activate the audio interface
+	ret = usb_set_interface(dev, 0, 1);
+	if (ret < 0)
+		return ret;
+	ret = usb_set_interface(dev, 1, 1);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * The bulk endpoints just activated are not immediately ready for the
+	 * usb_clear_halt() calls below: without this pause, EP0 stops
+	 * answering anything at all until a full USB re-enumeration clears
+	 * it. Only ever reproduced on a single-core host (Pi 1B, armv6),
+	 * never on a multi-core one; bisected down to this range with real
+	 * device power cycles. See github.com/fvdpol/alsa-jockey3/issues/48.
+	 */
+	usleep_range(25, 35);
+
+	/*
+	 * Clear Feature (ENDPOINT_HALT). A failure here has never been fatal on
+	 * a device that is still answering, so only a silent EP0 aborts -- which
+	 * also avoids burning two more PLOYTEC_CTRL_TIMEOUT_MS on the remaining
+	 * pipes once the first one has timed out.
+	 */
+	for (i = 0; i < ARRAY_SIZE(halt_pipes); i++) {
+		ret = usb_clear_halt(dev, halt_pipes[i]);
+		if (ret < 0) {
+			dev_warn(&intf->dev, "Failed to clear halt on EP 0x%02x: %d\n",
+				 usb_pipeendpoint(halt_pipes[i]) |
+					(usb_pipein(halt_pipes[i]) ? USB_DIR_IN : 0),
+				 ret);
+			if (ploytec_ctrl_ep_unresponsive(ret))
+				return ret;
+		}
+	}
+
+	return ploytec_get_status(intf, &status);
+}
diff --git a/sound/usb/jockey3/ploytec_proto.h b/sound/usb/jockey3/ploytec_proto.h
new file mode 100644
index 0000000000000..6250d51f5886a
--- /dev/null
+++ b/sound/usb/jockey3/ploytec_proto.h
@@ -0,0 +1,55 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ *   ALSA driver for Reloop Jockey 3 devices
+ *   Ploytec USB Protocol Handling
+ *
+ *   Copyright (c) 2026 by Frank van de Pol <fvdpol@gmail.com>
+ *
+ *   Comments here and in ploytec_proto.c cite documents by paths beginning
+ *   "re/". Those are the reverse-engineering notes this protocol layer was
+ *   derived from; they are not part of the kernel tree but live in the driver's
+ *   development repository, linked from its MAINTAINERS entry.
+ */
+
+#ifndef __SOUND_USB_JOCKEY3_PLOYTEC_PROTO_H
+#define __SOUND_USB_JOCKEY3_PLOYTEC_PROTO_H
+
+#include <linux/types.h>
+#include <linux/usb.h>
+
+/* Packet format/structure */
+#define PLOYTEC_PKT_SIZE		512
+#define PLOYTEC_MIDI_OUT_OFFSET		480	// location of MIDI data in the playback packet
+#define PLOYTEC_MIDI_IDLE_BYTE		0xFD	// send when no MIDI data is available
+#define PLOYTEC_SYNC_BYTE_OFFSET	481
+#define PLOYTEC_SYNC_BYTE_VALUE		0xFF
+
+/* USB Endpoint numbers*/
+#define PLOYTEC_EP_NUM_PCM_OUT		0x05	// Playback & MIDI Out (EP 0x05)
+#define PLOYTEC_EP_NUM_PCM_IN		0x06	// Capture (EP 0x86)
+#define PLOYTEC_EP_NUM_MIDI_IN		0x03	// MIDI In (EP 0x83)
+
+/* Protocol Commands */
+#define PLOYTEC_REQ_STATUS		0x49	// bRequest to get device status
+#define PLOYTEC_REQ_STATUS_TYPE		0xC0	// bmRequestType to get device status
+#define PLOYTEC_REQ_FIRMWARE		0x56	// bRequest to get firmware version
+#define PLOYTEC_REQ_FIRMWARE_TYPE	0xC0	// bmRequestType to get firmware version
+
+/* Timeout for the EP0 control transfers above, in milliseconds */
+#define PLOYTEC_CTRL_TIMEOUT_MS		2000
+
+/*
+ * Protocol Helpers
+ *
+ * All of these take the USB interface rather than the USB device so that
+ * dev_dbg()/dev_err()/dev_warn() attribute log messages to our driver
+ * (e.g. "snd-reloop-jockey3 1-13:1.0: ...") instead of to usbcore's generic
+ * per-device node (e.g. "usb 1-13: ..."), which is what struct usb_device's
+ * embedded struct device is bound to.
+ */
+int ploytec_initialize_device(struct usb_interface *intf, bool bounce_alt0, u32 *fw_version);
+int ploytec_get_firmware(struct usb_interface *intf, u32 *fw_version);
+int ploytec_get_status(struct usb_interface *intf, u8 *status);
+bool ploytec_ctrl_ep_unresponsive(int err);
+
+#endif /* __SOUND_USB_JOCKEY3_PLOYTEC_PROTO_H */
-- 
2.47.3

