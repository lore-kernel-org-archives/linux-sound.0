Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604118;
	b=3a4qUthWVMEN7MjtpjmLqVXHDFj2sDToBS9WDd4NceCpFSs4fJXdRVYtvGT2cqLs8G1g
	 m1eYPUi0OIyL2sxscg5FI3LMZx0vRgbedEWtsIcuhc0/e5DPBNh3YcRewsrYYfJV06EJF
	 D5TEVfrRjQyXj/Tk/by+OhGdqTQh4shx+Wfow2iDtwrcp1czstDOX9vo9g121jGk8eR0n
	 fTarfMlQC2/5U5QE3AubbTY6fIptRC1yDbsN/u9M2b627SEx+p3r8AbSsA6FlVoPCr3cj
	 ltoST5Hu2/PxvQa/n0aNKcFktfbhOkdpmChFjrTlRzXs2HM3Prq/FL560R3c+EMLpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wDsiIdtMh97dPdtaFuno/ANRlag6dh8CS2gBtMD5ixU=;
	b=3kP6tfv8Hj0pn8fk9ldEgbqljnBOJqaUoi45GO1D9RMLXN6TThSjpNA0jmWiVnwCX+Nf
	 KJ8FZK0FqsPdSrGnOXpd4E3KuqgHC3yLb6/EP0U8nWXazbqI4NtNbkYFyHW/7V9DLwvJz
	 rFHVSBuEQxYO+wR4Y5xTnusMKhjfq6GeSzDasNQ5IH/2G4pxAzAXr5ZGxK3lnL1OW7Qel
	 qZJzAYmgSxaS0IKsHGh7Y900Zu0NiJYqPMpBcCyNoOE7wH50BzUNbCAd6NgQDw21YJyYC
	 VjesbtvdeNKG0mgya/Uu4Y3Z9n/f1qBNYULX4+nHKm4NGOf6HFWQZEHLA8nnyAlBLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUEIgz0P;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A1606A334
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 14:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C71A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUEIgz0P
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4f4095a7aso19087697b3.0
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 06:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604117; x=1798208917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wDsiIdtMh97dPdtaFuno/ANRlag6dh8CS2gBtMD5ixU=;
        b=hUEIgz0PYI66Lyzi4+yeIeN180OtmQYXVPKQNSYYsiCtvy8h1QegTxc0UhIZDyS+oa
         n93JwcB0mc//Griu8ArsObBQad4/iShPBNa2AAC27sn+qGKIbrGAv3OjzLWdm4KHpKgX
         +svDrvGXQnUsSsHFLbzDkXLDzJ2H3aIqCn3ALFQ2pg5MOpjFoixrKCfD2Hzm3IqAZh3t
         XXn55YS7wg05oFOVz6E8KAyYTeYD0eRbdvKd3wyBFTNrO7A4WXNQ09yefI0gs1G76wQX
         JXnh/vQ8SNdL6INyRlgXfimXBtOIjGMegQUMkRMX5Y04n1SO7+HSO544E5czMcr1A5DB
         2kDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604117; x=1798208917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wDsiIdtMh97dPdtaFuno/ANRlag6dh8CS2gBtMD5ixU=;
        b=BA2k2Lr/odMprEPxV6hKS10Y9XNfcZzJt5RL5Wi25HDDGzvINTPLQdqJU1/3i2w4Tu
         77eLrgOEZwiQ3GmobOAF4Anm17svOlPpAPdodl9V4I9hoUV30Vum3dDeor4Uzld0AT88
         Y5YgGXQGyAnLusiHr1kFnTcgDKgSu2LkjHnGdnw8fJ7gBxDu4kUETNGvcr9oDb5ypUTV
         rhyyC7v4H3E0sr3kyyP44JEuYE9FPZxDScYLXI7YFR/GNdyXI3h3nTdGF85f32KCxDUE
         iJpUFnUqxM5ROe0NQmwVMrbVTAths3cXEO/Fq9IR3QHC1wsrZbtecAs7bB/rPp+klCj3
         OHxQ==
X-Gm-Message-State: AB4q+uF9E2td5vvmX/aioBYSqjoupZyDtf9ZYWU2GDE04Luq9JmHHBo5
	ldAMOSBAY4QRXt1XL+zB4pMMVeLMLhuZq/4H7sWZ0ULH32SevHULfoybUY93Zg==
X-Gm-Gg: AZFdTZcpsJqkdMJs1gT+nRck9F/VN2SmY0q/7EYU7R1BwsKzWQ3hTQ7y/mY/WCkzMHj
	HHEmHkPvQXRecabEkk18INJeCMHnITctnKrprBxfthplkTRPA0bKhyt1xseBcH16KSSny4E6PYa
	aN4CeeoBZWGCJ6lbmOE0dM/Ry7QEmrFiIzjUw05eqIZTsY400YrgHyvk2Kd1G4BraRIPKM2bNGc
	ZKzQJ8nltz3jtC+WOIE6UVgMYC69B9EI1tP273wJt4X2BQ2Y0konN2PLoTLCi0zwuppXAwJ5hlm
	fkfuON4HihEy5qYjMgTYI8xe50UDSHfemjH/OWIVjK/a20VW3CfWsGQ9jSIbNzOcXmnmeTE7fyY
	RzZ5bGPPMaP495d7/bJh15NVN3dF2WlSk9bdBr7TfqAGrDdRMs75fcUtJmrxWrMWOJLSDip4Krd
	E69jyToDyflM7w0IuS8kJzZAm5phI9TIzKkbWVEPSeBWFaakuq1CiQShORjOFOUhQDZofkZqmgy
	1HJdWGdNzNa8PozcVz9wmh33kWHLgK47cg1n2U7BZCvI9W7dUSZUCxXAaFEErqr7o1g3Sd791q9
	TAeUryqJyV9D6PsGwsKtdblR68ggK6X4L1osMyC8QVMDgbRNpBSF1T5FZBQa54snOgNDuA==
X-Received: by 2002:a05:690e:4192:b0:67d:9d2b:91c7 with SMTP id 956f58d0204a3-680cf939bb0mr881077d50.54.1797604116737;
        Fri, 18 Dec 2026 06:28:36 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361b11sm4514887d50.4.2026.12.18.06.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:28:36 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/intel: Fix hang when removing a controller disabled by vga_switcheroo
Date: Fri, 18 Dec 2026 10:28:22 -0400
Message-ID: <20261218142822.1919203-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a MacBook Pro (15", late 2013) whose discrete NVIDIA GPU and its
HDMI audio controller were powered off through vga_switcheroo, unbinding
snd_hda_intel from that controller never returns: the unbind task
sleeps forever in snd_card_free(), holding the device lock, and the
machine can no longer power off.

When vga_switcheroo turns the controller off, azx_vs_set_state() locks
the card with snd_hda_lock_devices(), which sets card->shutdown. On
removal, azx_remove() calls snd_card_free(), and snd_card_disconnect()
returns early for a card whose shutdown flag is already set. The card
device is then never deleted, its last reference is never dropped, and
snd_card_free() waits for a release completion that never comes.

Drop the vga_switcheroo lock with snd_hda_unlock_devices() before
freeing the card of a controller that vga_switcheroo disabled, as
azx_vs_set_state() does when the GPU is switched on again.

Cc: stable@vger.kernel.org
Reported-by: b1t0y <49603418+b1t0y@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/277
Tested-by: b1t0y <49603418+b1t0y@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 sound/hda/controllers/intel.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 1f754f04e..25e6bb824 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2485,6 +2485,15 @@ static void azx_remove(struct pci_dev *pci)
 
 		clear_bit(chip->dev_index, probed_devs);
 		pci_set_drvdata(pci, NULL);
+		/* vga_switcheroo disabled this controller with the pseudo
+		 * device lock (card->shutdown = 1). snd_card_disconnect()
+		 * returns early on a card that is already shut down, never
+		 * drops the reference of device_add() and snd_card_free()
+		 * waits for it forever. Unlock before freeing the card.
+		 */
+		if (use_vga_switcheroo(hda) && chip->disabled &&
+		    hda->probe_continued)
+			snd_hda_unlock_devices(&chip->bus);
 		snd_card_free(card);
 	}
 }
-- 
2.56.1

