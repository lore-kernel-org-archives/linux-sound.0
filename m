Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247619;
	b=eNCsruoBLrqJe6ZoFoCq3RBdrNza83sy8zu7cKDb5RxIfA3rPQ9VyJuRbd0k7r8dMFS3
	 wAEaX3RAT4n1rWyEu0kjtIXH3K0mmS/iM0LbUaZEdTxDIOgxBzU5olIYdM+nN84w77zsp
	 /3jP9SeCZrBKSR7Jc5+DGsjy5ZlR4S9sZLXcyk4EHv145eTUxC4bE1hMdSXz8eYkbNDSp
	 ghRRh4/YnXJ8cVu0TS9nfKLpdRAwiWGhyPkB99In9c4GuhINXPNTK2T4IobKYKNGbI0ub
	 ebhnkCprfD6DE0AEhAo1eps0fNP/XNUvtBeR2Tpdj+C2cQN01bgpY0zEvy5opUMIa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QQPgHhKqMFrYddxDye28NSzHFeDKgFBcpKBO27Ls20A=;
	b=ZBtAuKhVzFDr9Au3fjZHbaI/RrHLt14RARa4EIy4uBDq72F2cFbq2wi2AEVtWFvA3ie3
	 mYOgAqStIwcUgfGxGeh9/Yi8KEu5CQTyammrQjRYgKkgyuM+J8zlduPoOcUCDyl3lmoNE
	 5NE+Pw2r+6wjIDu8VC9NSyfb9p9gGOcBo4N4BnvtAZVQd3ZK4tdHRHnTnlYfNw1WWh0Gh
	 fSVOD+RXBKYG6iFrRn28ifT4pdJC1741C/R+TXJArO1pqLqII4NAgOiuckNgSuKEBjB2g
	 lkgIgzXE92gTxHQ6k0/oRJuCLyF2ceosVBnEGSUzLQ3/P9TgatdOldWkF8O95GUQf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zp8EwtGc;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA1D606A686
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA1D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zp8EwtGc
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921df18a675so30887576d6.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247618; x=1797852418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQPgHhKqMFrYddxDye28NSzHFeDKgFBcpKBO27Ls20A=;
        b=Zp8EwtGcZAeub2TrPNU0jR7P4U89S6W9S7j6oqjtyq2c2Z6DqUvTRVZI4vRAIGIgtW
         jAk8UimWq7eGlrJy7WqwPgqz0nqG2r1Rna5XJjv+qSr2yCla2VOWp2rLQtNYL+PJmBn/
         izfrV+ds53w7TfdW7ivo1Gi9GOkbXpE/FrjDlg+lmLbPgD8hQKKfrttYcNV/FHcPCMSH
         ai/UhegmEHggxC4dQiopiHBx0Otl1dc6L+8/5f8M+9TNMd5m7dlkhk76DipGst1bg3TE
         gOtkTs/v5tthA4JSmLdc3T/x47q5VAB8uSYoLw0PORryoffvb8P4j22XJawSiksESq9h
         /yuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247618; x=1797852418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQPgHhKqMFrYddxDye28NSzHFeDKgFBcpKBO27Ls20A=;
        b=N+pTovtWvBvd6dTUNPfvyl7C4HmGKmGVAImac2E486wDoHCWW8ednr7NA2Oc3SNoTN
         6Vgx7CqGKdF+NpvRJc7qoWhHqbX2UBONF8Wf2dE5QMPxjr/Hcrfd+kFNMgH7F/cw1Rvd
         LauGiaF1gWwyg9432PtQ/sYDe18wUKUi7r3WMQrX/o1MteS86gejRYmqZ7A08XU5m7bG
         Q/LlRKOCQzCVqbHnt6RDoqMCpguw+hE/vsgMDrD8Z52/f0kM1zyplzP5a0VH0+b8PgXR
         aVfB1MrxFbu0YcqBsSmL4xTzFhJBQTOHdefMuQQWSbZnjnOQJFiA2O+hfysLfnE2fN3k
         e6Ag==
X-Forwarded-Encrypted: i=1; AL+hErHzLJbvGhRTOw2EKZjmWfVFQehogu49yUQCwWImTJ1uDf9I2MEs1DytFlnsWuIMVj4hzF673SGgbJvorg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK5K7OLbRiKlfJq2jg+iHApkqL9a+ztJO37RnlY+sM/KJapNil
	didqXZ4lKwKaCDO6ucg7uuxG9xdtgSWhtiU5esIM9nMqkXZcC71VRH/3JY5cMsmEipw=
X-Gm-Gg: AZFdTZd7UEPU8orMLhcBUm4SgY2bIE4IL9YF2HTFsEOimq0pr0oAwG0SZJyq/92wVzv
	4DhWLJmGuecfBWeZsaEQhRuZMuAEMyfOuV14vyQL1ncjTSd4j61VXoKm2GdtRcPUuBWecTp0DgV
	ssbIUWtP1sCxG13bMiBBebd+zOhHvw0O8gYueScdW2VKPON0a2F568Km/TV7dJc9c9acjWnNc17
	fedUwCyriWWf3cmkAUVCeky1++s+pVUjrQaVGN0YZl2MMZtXz9XMXSB9U4iv6KDlOFJnGJKcjkY
	Zmer8HhaX74cd5V0jP/ZFjzq2/ibZOClqJosPvmHMe7rsXp/lQtMV7hDR9YAj3mlOkjU+Oi5+MQ
	csBLuDouFkDOd2LjY/TeTcurR1XdF04DIEtCQ+87ykfuTKWQ88hO39GNrWKSkiKAumatEaOp15s
	u0t0z4H5w6+YDSaH/4dQKVfXCPzf7DStm2Cr2cm/AnTGoY7OAnFx53lMRoSqAguHsffmcfgNpxX
	SXvSfwe3z2nLlin7hpXY5g2vcnCxdyMWsNpufbfHqZ8RlD27qWLAufdr9kkJQa6lyCxV6vK62S0
	ZDZFSrMqP/XpiIT5/vgYPRvyDVDgxhn+lz3bXdT6EwDbpCXgDYQ8O0KWQr/LdvShzaSRFo3JS2x
	Rg3SwPvOuk9fBz12QDDZgPFfbzVWG7kyN1hPC7wT4zNm9WZDUn+w=
X-Received: by 2002:a05:6214:5705:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-923f5e1c3e2mr128252476d6.37.1797247617918;
        Mon, 14 Dec 2026 03:26:57 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm33618546d6.41.2026.12.14.03.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:26:57 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v3 0/2] ALSA: hda/ca0132: Report the front headphone jack
Date: Mon, 14 Dec 2026 07:26:45 -0400
Message-ID: <20261214112647.1442693-1-jdsangster24@gmail.com>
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

Hi Takashi,

here is v3 as a series, as you asked.  Patch 1 takes block_report out of
the bitfield, so that clearing it can't undo jack_dirty.  Patch 2 is the
ca0132 fix from v2.

The series is compile-tested on for-next, each patch on its own.  The
ca0132 change was tested on an AE-5 Plus as v2; v3 hasn't been run on the
card.

One thing I left alone: jack_detect_update() clears jack_dirty only after
reading the pin, so an event that comes in between can get lost there,
too.  That's older and separate from this series.  I can send a patch for
it if you like.

v2 -> v3:
- New patch 1.
- Patch 2: clear block_report without checking it first, and drop the
  comment about the shared word, as patch 1 makes both unnecessary.
- Use the Assisted-by tag.

v1 -> v2:
- Add my missing Signed-off-by.
- Only clear block_report on a jack that has it set.
- Add the test result.

v2: https://lore.kernel.org/r/20261213164849.158186-1-jdsangster24@gmail.com
v1: https://lore.kernel.org/r/20261212183210.3119608-1-jdsangster24@gmail.com

J Sangster (2):
  ALSA: hda: Move block_report out of the bitfield in struct
    hda_jack_tbl
  ALSA: hda/ca0132: Report the front headphone jack after a plug event

 sound/hda/codecs/ca0132.c   | 9 ++++++---
 sound/hda/common/hda_jack.h | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)


base-commit: e6dbeaf573d11043052c0ea0dbfeb47885263aef
-- 
2.56.1

