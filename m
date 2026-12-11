Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979291;
	b=jTRtzjW9sm1OMbMkeJy55tCmHP2QH5uuoLtJaEe9matBLZG+Pcj0lqFMYKS641g97Y9O
	 mcbWMF4laWt7o2DWY7CMq14pepUpLTdh4Nv30oKkPB6ud7opO8m//kP9nozR1Cb/OuXB1
	 KvB2Hua9UVPALyZtmhd3A8K/nlblk+TkuCB+qPjNPMaAnqe3O0wlyFxUdHnS12eoFEkO8
	 cFOGTAV5y8HjVsMCUUKWx1cemCWRz9ric0QUK4hwcLpmAJhQ+kJj0tUtbt2F8YqR6K1iv
	 fttzfe4ljXAwbE8M/3vyykAhXdqID5cIbFDNfN/HkAY0hMuFj8ReH3fTTszR2Je3SVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979291;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=MlWOim4W/WZvLIaLiHQZ2D0rHelQk5FEvhq1zsLn6FE=;
	b=JURH6qU4zwTkNDkfmPceNc+h2pILfBdtcOoQALGUXjBVeJFhW4P8ccC4GLe1gpIFcjdG
	 uP+9YpNLhIZ25caoHmjRajXSTxaMLYzlLaxsrbbZc5GjBMLMsslyUNQAx4mAAwK7PwnN+
	 UatroF+hbzTLa67Pjv/Yp7s5Pcw2aZ9798UwBTN9Qsk/rssrzRO3+Ah0RZm5Q2m3zHDjU
	 JXWv2X+gOIqg83kDq6WIPCT4a4JYzOM7Cg+fi3sZ+/ckAUBK2Odk7oDD0eH+e+xCMCg+x
	 gbjJ0jW4biU/AXjr3C7G0+Z9foVVbnNh/oQDDpr/boaRQGJo3EiZ8n/ho3F2Igm3hTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K6Age8PS;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34364606A68F;
	Fri, 11 Dec 2026 08:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34364606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K6Age8PS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70952b9ac;
	Fri, 11 Dec 2026 16:54:44 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: atmel: ac97c: request IRQ after chip state initialization
Date: Fri, 11 Dec 2026 16:54:41 +0800
Message-ID: <20261211085442.462684-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2644fd87803a1kunm40c5236ecdf5b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQkgaVhlCTE1OGRlLQktKSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=K6Age8PSEa/l++pvFfKfnMwLww4qdnrXvmHWyBVUlnsjgPIh4BKS8Ku7Q+p+yp9wO3Lv7U6+WK5w9f4a62KEYCH7Rxi5MtwKuu7dNpvbz0XtGwuHTneN9ajlXMey1ZA+Iia1qc9ChCI9Bg20Ab1hg/W1HatbW4Xwg91RrV4+WHU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=MlWOim4W/WZvLIaLiHQZ2D0rHelQk5FEvhq1zsLn6FE=;
	h=date:mime-version:subject:message-id:from;

atmel_ac97c_probe() calls devm_request_irq() before chip->pdev,
chip->card and chip->regs are assigned. devm_request_irq() enables the
interrupt line immediately, and atmel_ac97c_interrupt() starts with
ac97c_readl(chip, SR), so an interrupt delivered in that window
dereferences a NULL chip->regs and oopses in hardirq context.

The peripheral clock is enabled before the request, interrupts are not
masked before it, and the controller reset is only issued after it, so a
pending interrupt left by the firmware or by a previous user of the
controller reaches the handler right away.

Initialize the fields used by the interrupt handler and reset the
controller before publishing the handler.

Fixes: df163587eab1 ("ALSA: snd-atmel-ac97c: enable interrupts to catch events for error reporting")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 sound/atmel/ac97c.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
out-of-tree (its Kconfig symbol depends on ARCH_AT91), bound to a virtual
platform device, and one interrupt was injected in the window after
devm_request_irq(). Before the patch the guest oopses with "BUG: kernel
NULL pointer dereference, address: 0x50" in atmel_ac97c_interrupt()
(3/3 runs); with the patch the same run produces no splat. Builds with
W=1 and default options are warning-free.


diff --git a/sound/atmel/ac97c.c b/sound/atmel/ac97c.c
index 234549e17351..3f660c09472c 100644
--- a/sound/atmel/ac97c.c
+++ b/sound/atmel/ac97c.c
@@ -726,14 +726,6 @@ static int atmel_ac97c_probe(struct platform_device *pdev)
 
 	chip = get_chip(card);
 
-	retval = devm_request_irq(&pdev->dev, irq, atmel_ac97c_interrupt, 0, "AC97C", chip);
-	if (retval)
-		return retval;
-
-	chip->irq = irq;
-
-	spin_lock_init(&chip->lock);
-
 	strscpy(card->driver, "Atmel AC97C");
 	strscpy(card->shortname, "Atmel AC97C");
 	strscpy(card->longname, "Atmel AC97 controller");
@@ -749,6 +741,14 @@ static int atmel_ac97c_probe(struct platform_device *pdev)
 
 	atmel_ac97c_reset(chip);
 
+	retval = devm_request_irq(&pdev->dev, irq, atmel_ac97c_interrupt, 0, "AC97C", chip);
+	if (retval)
+		return retval;
+
+	chip->irq = irq;
+
+	spin_lock_init(&chip->lock);
+
 	/* Enable overrun interrupt from codec channel */
 	ac97c_writel(chip, COMR, AC97C_CSR_OVRUN);
 	ac97c_writel(chip, IER, ac97c_readl(chip, IMR) | AC97C_SR_COEVT);
-- 
2.43.0

