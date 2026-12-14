Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247631;
	b=K7bxTE+ZK2TlHTu06UHnJIr1RVUkIt3cMMnpNyBy07h23OWdtqkvk99bHNf+NNwvdzQ9
	 u9GNz24hmhkw9YUYDWTWFozUXx+Ihf1AaORJ0pH0+EccurCqHzR3S7KCuzbRK38zKnWmY
	 qJNGZGJupFr+wslhIctmKeysiRTUPxYjoWS7u6GpAT6njsTqeBU3l+oMCt01kfYmg0YKg
	 iuZZmtFdpbcIR2FeSgDOb3mz1/PblzhgkWD+gMWTRpTK13WN5OS8Z3QGdV2kXx4aqoh+l
	 +kwjAnkAHlooZY9s7NYHTisrCMLdl8r2fxRdNUERCw3ieVrVjk+MIFmp3cUo4hPoZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNhJSGvywGJpwsJb6lgSkhOGdZ3KBXQFWH6WhejgMXw=;
	b=gnRMhqy/1KmusP4B/ZFb+5hWGJE7uimEQc6yn1jM313wq0y5IhrD1oZGy57OUhBXEGc5
	 lj5QAuu1kJzj/dYWTURASIVSpsDWlbkCVSN0YhcEVJw9K9uiEuLhVc8AX3nNTc76omOgq
	 tvSyLhgYx+M1ZKGyseM/zJ3VyL1iw2aIyhE+5QxBUJYuPzHZzR+NSgGy8ypfFRk3aa/aX
	 Az8yB492sLbDyMDC4aRomOdVz8GGHCwoMiNRLcrVPqmEQMDHnhUToPmMAGHUOG7Mb8Z1T
	 b0EucvW4hCPa7ozXneKN5j2UMquL1GNd7mFqyuclidvdpGsBE7Cm/txir5W6bc6IMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAFqZRsG;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF91606A336
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF91606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAFqZRsG
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fc7e8596fso11785701cf.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247630; x=1797852430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNhJSGvywGJpwsJb6lgSkhOGdZ3KBXQFWH6WhejgMXw=;
        b=hAFqZRsGMiwDKMfGb5IytuRmx95aLY8odL3NFydYMhDxtNSTcHttRzf+WHJrUxrwot
         cBSNzxKuu2dfl1pqkgmAM5xZxQoUqFK1h5Z6joNhTmGOhX6rLmK6mSv2AgiXIJUCWd/X
         u7MRHvZMEINBCrdB5rbIoltBLiUT7No8ChKDpWCw87xIHlA+zoWe2JjvXAtSpdVGNLjY
         0SImqlj3EN/gLdvl4JMIgFx7tv6TSqWMZsrjZqjkq6qP8jjPi5WMv0Af8ON7hW4TOEmt
         zD8HHdDGNUr5V0ZobextuBTdaUIv3E1MmFMloLY2AQR9r7QGWwaz18MNlgn+4F3kRJQG
         HKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247630; x=1797852430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNhJSGvywGJpwsJb6lgSkhOGdZ3KBXQFWH6WhejgMXw=;
        b=Goi6iHJ6d5Nh8MD/qtWf5WVMpIIW9grCJtuvnrLrmHFtptqg4atSdeX6em+kWODLDN
         UPa4AvNkZjSC6DNDaC2ITb5akt0MMwIvRu8pQvE2Le7+sgs7nMkeWAUaWAlFQkI7BbBd
         ud9Xlz8yJ3pwVoeAzrg3xwNjTaCNqG6lAvyRCIxgmOvGdSnUj+XNzIBADa1c/RCQQUJh
         UgQR3ngLQKaneoBTPOoeFHShF93fpL6Y8OvJM7YtgUaDbcS6d0DYpo30u+LtkA/W5FFX
         xxORDrFwcv4XOmqZ54+gOILSDzvmT9w3piU8kpz5IdW2t2uSbmRQbJt71VDJt0SmmHLC
         UepQ==
X-Forwarded-Encrypted: i=1; AL+hErEkg11on+JAIau1CQW1WC0segplxQp505WkeBz99dYLDD57bYtBMXDURyb5UTtW4WAS+UmXij+3WGHk2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OcTGUElO3TAKjEhdpOM2whETyDjRTC6t8yiCVNdRaQund5HuB
	20dOOLnKjAMLmB+qTgV2meiPvfv0V/6DoFaid7jIqM2W7HeLO5Q/N6L2
X-Gm-Gg: AZFdTZcVbeHdx5LBqA3ar2K0P1aJXI1mCqm0ijsljUkXeMc/w8mjOYJ2KILVDGfGCja
	LzEn9iTnUGjs7lMf8TXduN/ZZQw9j2Iu3Ii4L7/FdKU7ioGRTqygbq4mnvnwm+5BjO+wBeiwTEr
	ZS6dekUb09T2whTpHugAEQX1EQ/bMBuD8ZP8enl54fGI+mbQdgqL3cQfE/+mJ7q5CQugI3l3qnC
	DbnUpNlmUGPggi4tYslmOvicSkgNT9y7/m94xfe1JgCMDmKMqQfg6JCBSzou4iH9QLvdXPuExQk
	7lCW4xZ0oV64EYKY7xzPc3CkS4IXTUBpl0nRg3dziGcwxk8m+PW7yI5LytBqA8aL0fo7RIYDcVC
	LKjqG0kxTrthRraioMTEgzb+UA3wdM56gsLnhcXfBPw81A7dIZNM9cafwNjcnnPBtBb/F2vMUN5
	8G5UEt/4NslXbjtb1uaZkd2t0D7Qg/mxAh/q+RlZG5Ao1hlBSPUOGyc/3y69Fj06hFD6KzSS4iI
	kAUBwH/gRv3Rk7y24G3xqjqgmpLLojtyZiovvGyzcDHG91UIi2iZaLVKsmj4X39EWHLFGL1/kF5
	4EsHDi11/Z36x+XNUXxMhK14LNgJdkHsIjd3oDcjsSm35NO1xi0mijhi+Zn99DNnT6KzjGTIDO5
	69bYbycY6xrptJ4HxjeQ3jqyygS51/iiJ6ZGdjr63blDedxjTMDZ6
X-Received: by 2002:a05:622a:7a10:b0:560:2320:33be with SMTP id d75a77b69052e-560232038a7mr37123641cf.66.1797247629770;
        Mon, 14 Dec 2026 03:27:09 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm33618546d6.41.2026.12.14.03.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:09 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v3 1/2] ALSA: hda: Move block_report out of the bitfield in struct hda_jack_tbl
Date: Mon, 14 Dec 2026 07:26:46 -0400
Message-ID: <20261214112647.1442693-2-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214112647.1442693-1-jdsangster24@gmail.com>
References: <20261214112647.1442693-1-jdsangster24@gmail.com>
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

jack_dirty and block_report share a bitfield word, and nothing locks
them.  The unsolicited event handler sets jack_dirty from the unsol work,
while ca0132 and cm9825 clear block_report from a delayed work of their
own.  Both are read-modify-write accesses to the same word.

If a new event of a jack comes in just while the delayed work clears
block_report on it, the delayed work can write the old jack_dirty = 0
back.  The pin isn't read again then, and the plug state stays wrong
until the next event.

Make block_report a separate bool, so that writing one flag can't undo
the other.  It takes a byte that was padding before, so the size of the
struct doesn't change.

Found by the Sashiko AI review of a ca0132 change, not seen on a real
machine.

Fixes: 0f568959de1c ("ALSA: hda - Add a block_report flag to jacks")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/hda/common/hda_jack.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/hda/common/hda_jack.h b/sound/hda/common/hda_jack.h
index a06b315e4b05..a45b6b64d936 100644
--- a/sound/hda/common/hda_jack.h
+++ b/sound/hda/common/hda_jack.h
@@ -37,7 +37,8 @@ struct hda_jack_tbl {
 	unsigned int jack_detect:1;	/* capable of jack-detection? */
 	unsigned int jack_dirty:1;	/* needs to update? */
 	unsigned int phantom_jack:1;    /* a fixed, always present port? */
-	unsigned int block_report:1;    /* in a transitional state - do not report to userspace */
+	/* not in the bitfield above: written while jack_dirty may be changing */
+	bool block_report;		/* in a transitional state - do not report to userspace */
 	hda_nid_t gating_jack;		/* valid when gating jack plugged */
 	hda_nid_t gated_jack;		/* gated is dependent on this jack */
 	hda_nid_t key_report_jack;	/* key reports to this jack */
-- 
2.56.1

