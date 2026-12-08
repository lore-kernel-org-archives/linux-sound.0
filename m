Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736485;
	b=2vY78g7SFA3FYt5En7fvWMoIZDY6v4QBP06wHkhOdtPF04RLZvOrhDlU03umSce8G1uy
	 xFFg+xPWZqKEVFSXVeo7NIX9bi53hTdVyvwt9zNSGkckn8k8c7XTgNRB35ou7/A5xIopD
	 WVtF+wcp7LXOjPbHV1l6V87NsasXHf0QdxfwCWAPalrJLnb4BOUaROp0ml4VjNuAbcPN0
	 EP0ubQoBd74JvB6SGoNeMoXTB6X6rsfEPuQ6LGNLtPxxsGcXkogtmVh41lJ8gSsDA+pSn
	 IDQ9osyBlhWhztRyRpZgM60jwPovZXnrn01oZee6XC+9gxoSIrsxOUdxwWoGTk6PEQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736485;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=b5p4kIje5I6jFoKxEaUO63Abb7G0+XVTrQW690B+7Us=;
	b=BYNl+vq9JwXH/ZMSAlMmONFp6asQSgdxKiUXkHG+Qq1L8eeVXys/46yLsBYE4nK2T7t3
	 5GgyUFD7iCJWOIqM+E1nEcb+xI6pwXYiToxbtKdk925mOdBdFR0VMb56Gx4lBkh8OK76I
	 gLiTUv86Q9sElQ65HaH+E3sT77c0sZnb66+vPiC1Lg44Bs1vdsC55fJ46afSzj8lkhhDU
	 D4aNOdK3HSDk98TXPZrdWUE94FqLMCnR7XMq8LZFyXMZfO41Vu3I30pvIVAuYn869GbVc
	 ZJuimCACQNQ4Xa70X8JHuFMSyy8xDM2vP5fMMTan4CRI7xFWFPhDV6XYOOnKIumAO6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IwuPDT66;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66615606A32D;
	Tue,  8 Dec 2026 13:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66615606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IwuPDT66
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=b5
	p4kIje5I6jFoKxEaUO63Abb7G0+XVTrQW690B+7Us=; b=IwuPDT66FIxLB2Pai8
	bArgHgKTyr+7R5z2TktlTSj0GUIbbzCG57YnoEDEfcjEnsQnRYPaoZeAQY32l2o3
	UQRBuJgYC3i7PmuHUdCi6A1gY12H39LTUwbWRJ6qSYVlexmK88IXV45Ee9ckQo2f
	z0QuXl2rf3irSRGBXTXmUbq3g=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD335jIBRhr6c0KNg--.39324S2;
	Tue, 08 Dec 2026 21:27:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: usx2y: do not clear urb->transfer_flags after usb_submit_urb()
Date: Tue,  8 Dec 2026 21:27:35 +0800
Message-ID: <20261208132735.2151721-1-zihengw03@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD335jIBRhr6c0KNg--.39324S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw15XrW5Aw43JFyrCFy7trb_yoW8ur13pr
	97Wa15tFyDJanYv3WDXF40yw4jyrn0yFyUGrWrZa98AF15Aw1fZ3WxKa4Ygr43GrW7CFyj
	grnFqry8Wws0k37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jXIDcUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7ghUpGsYBcjNoQAA3E

Both usx2y_usbpcm_urbs_start() and usx2y_urbs_start() overwrite
urb->transfer_flags with 0 after usb_submit_urb() has succeeded.

Once an URB is submitted, it is owned by the USB core and HCD until its
completion handler runs. During submission, usb_submit_urb() sets internal
flags such as URB_DIR_IN and URB_DMA_MAP_* in urb->transfer_flags.
Clearing urb->transfer_flags while the URB is in flight races with
completion and can prevent usb_hcd_unmap_urb_for_dma() from properly
unmapping the transfer buffer.

Neither usx2yhwdeppcm.c nor usbusx2yaudio.c sets any driver-owned flags in
urb->transfer_flags, and the USB core manages its own internal flags across
submissions, so simply remove both post-submission assignments.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 sound/usb/usx2y/usbusx2yaudio.c | 1 -
 sound/usb/usx2y/usx2yhwdeppcm.c | 1 -
 2 files changed, 2 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yaudio.c
index 798c9bb53..d79c0e16d 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -522,7 +522,6 @@ static int usx2y_urbs_start(struct snd_usx2y_substream *subs)
 				if (!i)
 					usx2y->wait_iso_frame = urb->start_frame;
 			}
-			urb->transfer_flags = 0;
 		} else {
 			atomic_set(&subs->state, STATE_STARTING1);
 			break;
diff --git a/sound/usb/usx2y/usx2yhwdeppcm.c b/sound/usb/usx2y/usx2yhwdeppcm.c
index f1d5b4b79..6bdb578ea 100644
--- a/sound/usb/usx2y/usx2yhwdeppcm.c
+++ b/sound/usb/usx2y/usx2yhwdeppcm.c
@@ -465,7 +465,6 @@ static int usx2y_usbpcm_urbs_start(struct snd_usx2y_substream *subs)
 					if (!u)
 						usx2y->wait_iso_frame = urb->start_frame;
 				}
-				urb->transfer_flags = 0;
 			} else {
 				atomic_set(&subs->state, STATE_STARTING1);
 				break;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

