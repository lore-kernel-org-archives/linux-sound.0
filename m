Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180547;
	b=wnFuWYVkfpGXCf3CgZHM/DXYDLkaqmfFhqlUYv+a5zyWC5oW9rCm8dLWp9rs6KvAPzje
	 AS4d7Wvc7ppmI2GkrV9ZohpqUU1rcb5aDc1z1BWGV74z1Vhfa1r35rM6jmuoB/lWSS0IU
	 6N9287rbjRAlLBD8/MQhp3zfWbB5m4W9JMoKn5IE2444KnQAEyFbCIoLQ4fJvqmCJs1YO
	 vNdbQvcRfWxlyanhFIMizoNcQusES6Jxq5BumF1Z6PHSR7Vn2uvLPPkMjugSwZ+hkVpNr
	 JVks1cB8evNEWB5VgpXLGdH6b+rMpTZmAk4yR0suwF4Iw7MTJeOOqHPLcuTlNARxP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qZr1Ciw7pl4Zjpb84vNB39l4489iPHg+sI0iy0PFJ4A=;
	b=qGICu6nfiwJLsAAxWFrjp0q4RPtbn0AzpKK2IfwSvaGiU/18rU+f+0WuQbOrPsiKE8mv
	 xbxhpU5hT+YZJUoSbiBdrF5l8/848KKvU3ZIsfmZ3cwYv/RlvgS6Xe4wPrG4L706vV9I/
	 ZqJe0ssGqwjkioVP4oCIsnkwRXr6z+REfr6/AE6SO5dQxLn6+lS0j24rK7HIwgYWpcS9G
	 rxI9wwgaFQC/YbHqsSNeTBBbAImRAAtfujyGsR798diU5kBz+bO94kBc9G8qDrFwX7/Ub
	 QGagXdH/+Tk8Zr3CjBjjpMaFD8eORk3Xbzx3AdBvST/UOpXYFM/DrgH07sqhJ79pcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+reGCmP;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799DF606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 16:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+reGCmP
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f20b304c0so232052785a.3
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 08:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180546; x=1797785346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZr1Ciw7pl4Zjpb84vNB39l4489iPHg+sI0iy0PFJ4A=;
        b=p+reGCmPPJok/7IK055VM1378JEMyxOPrVkzMt3mxqpIinTYHolTitxAU59wOQd4X+
         LMYN+D9Gdvl5ePyWQsl9KW8iSw0yTsrBXf2Y+g7o/KlQhCocAKW6Q2aEF/lq4uQlMqc6
         j/xP/XGiTnunPQJq26CfLCQYOoKq+uwJGEoCZZbRgtc0/VXW+k8YVgBbTKb5+K6AX/69
         bdfQTJe+0wqow3MQ8ZWqMEVEpfSxA8hNli1ozOA/Ej+GBIqCyssXzj04/IFOBOp6P+3s
         7th+S071sw5EHTBgfyNFHQjzgM+V8fAuR5uZr1/Clo6SZoMd88iKzJD4OsgOePkjWQhN
         +zRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180546; x=1797785346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZr1Ciw7pl4Zjpb84vNB39l4489iPHg+sI0iy0PFJ4A=;
        b=cGwf9O7CjJ3DL0crbOOroglHzyM8d/+P1RBUorQem0rcp90PUYxBeAMf29RUn9+pCC
         6/+sbj3PFhcGhnaBcOF4AK+eYgb4fh52CeKPW7wTTMAO13jgY8W3wF5iMp7xCN0ghTYX
         kR9NTVYpkb7/R39Eqbn1zvvJVLysZVuPYYFnW2GCpLQuZHxsEX4ykhKpnZD+h/bFzN3q
         jvVkOPjJ+T202I/Rp774OjXc4RLMDQHJWPo1jRmeBUvwgfh8+PlfAUH5wFN86t6PMyJL
         JpI5Z6y9uYRRoB6zBIqQXBjKr77z/2YhSe99WAlTlTiUMA1kHzl1iQn6Xsz43Kz8XGgt
         EzvQ==
X-Forwarded-Encrypted: i=1; AL+hErGHX31I4vt4sefj4LOSO0PhXdgFiJDccqhlw9H8MyjhaT7gd2ABSGYVeCw7nqSCcp8hKygbm9Fh13fYZg==@vger.kernel.org
X-Gm-Message-State: APuU4Z82ZjGeOKVGEjAThq+TlvWq6kx75OK0JhtJgPfwH+IFISCf37NV
	gGOd0YVpCaRkxmEv+bZmYVyV3jncq8xrjrkwCM/rN0D2brbYuMyuMaFITBjFPwx+Uxk=
X-Gm-Gg: AZFdTZfJiW9N6ZikFRNBHDFyU4YrMYSP9TyWtlqm8cK7OPd/RrVq/cd0rkBkLHwp6jU
	fKxjDyUT0Pkzuf2SItY7/Lh1PCX1HOpM7UuIQUhtLmyZpSa8O+RYFDpE/0CLd4SiIWLXTaOTMp7
	U2ar5UThRVq3ekw56LDJKF1824Dnvsa+yz46vHyP6EOugRnSsmlKoiSJR26VNek7KDIOCZv6mLL
	12dQmsgLJCkNOZWvsBFNexuE2aFiOEk1YkwBLCTRE45MJwbZ1MvIYEXOtlbc90JuIBkfDzVl0Nx
	VFGwUxZyYJp9k1lmSuXgEb0h0meoeKDDeYOnNBLPs2KE/IuQGMZaSFmJG2VdCrhudS5TOEvJ8Le
	Sju9v7EwIYpJ3YHf4WPKGiJIH10gmkJJ/48Sbph4be/Gd4jCpfOdIX3Be6T2mnSU7V8NLJyHNKS
	EURaPxH4eO34OxNJlmIGJ03MGkGJDHgUzUIpAq2fc4zWbAU2as2+1LfE+0Rtjir1wSnzksxI6lN
	EY+69Cp56sLb+xBoQ6lkJkL88f+1aPAq5FfB65H/N4JbuUFLV+24uFttaui/0A/QgClOJvECpXi
	ahkDRTEBXBjfuKDBDU319aBxoSxMvR8VEKhGxu8wCQP3HYRjTIOVboUzO5cW6MIjRPLbLxOzCGD
	RNc9XxIMcBY2L5zC/ICBFJWf2Todyxqt4FqCMSqlwVs3Rw6PP8Jo=
X-Received: by 2002:a05:620a:690e:b0:94c:96ef:dcbc with SMTP id af79cd13be357-94c96efdcd0mr49104485a.57.1797180546208;
        Sun, 13 Dec 2026 08:49:06 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0922sm191550085a.29.2026.12.13.08.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:49:05 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Sun, 13 Dec 2026 12:48:49 -0400
Message-ID: <20261213164849.158186-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212183210.3119608-1-jdsangster24@gmail.com>
References: <20261212183210.3119608-1-jdsangster24@gmail.com>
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

hp_callback() blocks the report of the jack that had the event until
ca0132_unsol_hp_delayed() has switched the output, 500 ms later.  The
callback is registered for both the rear and the front headphone jack,
but the delayed work only unblocks the rear one.  So the first plug
event of the front jack leaves its report blocked for good, and user
space never sees a front headphone being plugged or unplugged, although
the driver itself reads the jack and switches to it.

Unblock whichever of the two jacks is blocked.  Both can be, as a second
event within the 500 ms doesn't queue the work again.  Cards without a
front headphone jack have no NID set for it, and snd_hda_jack_tbl_get()
returns NULL then.

Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
pin sense reads 0x80000000 with headphones in the front panel jack, but
the jack control of that pin keeps its old value.

Tested on that card with this change in Ubuntu's 7.0.0-48 driver: the
jack controls follow plugging and unplugging on both jacks.  With the
stock driver the front one didn't change in the same steps.

The code was written with the help of an AI coding assistant (Claude).

Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp hp auto-detect")
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
v1 -> v2:
- Add my missing Signed-off-by.
- Only clear block_report on a jack that has it set, so that the work for
  one jack doesn't write to the other one's flags while a new event may
  be changing them (pointed out by the Sashiko AI review).
- Add the test result, and say that the control keeps its old value
  instead of "stays off".
v1: https://lore.kernel.org/r/20261212183210.3119608-1-jdsangster24@gmail.com

 sound/hda/codecs/ca0132.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index b7c97a0793bc..80a55db97a32 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -4914,11 +4914,18 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
+	/*
+	 * hp_callback() blocked the report of the jack that had the event.
+	 * Leave the other one alone: the flag shares its word with
+	 * jack_dirty, which a new event of that jack may be setting.
+	 */
 	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack) {
+	if (jack && jack->block_report)
 		jack->block_report = 0;
-		snd_hda_jack_report_sync(spec->codec);
-	}
+	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
+	if (jack && jack->block_report)
+		jack->block_report = 0;
+	snd_hda_jack_report_sync(spec->codec);
 }
 
 static void ca0132_set_dmic(struct hda_codec *codec, int enable);
-- 
2.56.1

