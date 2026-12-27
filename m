Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336885;
	b=S4dOXlw5XTy/GQiEmSCFw61dxFa4qgBdyeehmNtaUtDX1CMWEFEKTAvF5b8Rfd5qjmPD
	 5Sn+ca9KtnfL3/Xf1/xdbRmGPdNYTVwH5w/qzy4I5fYzIzHQJJFDUF50ZQ9MV3pYXIYwU
	 LbAG5AAW7/FXJWqaNkXR2UBPgjLeaOmL2iaMgjdEKEpQkg7WC9kK/GuWqlu8kcd2K7c86
	 dIJcR9nRFJ+xFdj3fXd8I86pQ7nwDNUZCQxxE9zsxaX1ADLArAoN9QHS3lUIP3QZFbTKS
	 nIjniiFLlPoOJoMgzvkT76CJg6dU1zfRDD/gD/ozdk+8hCuKqylSUH7SORUfknZ/VBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4sMrnmQkSQHiVRk9ntO2tkRUZIlHUjrkVS9uyFEdEAs=;
	b=mTHcWSku7GmmnIwHFZZJahZV7ig0PtlA8YFpRoi/JOZzYoJBxsolcI/g22RL8ZbVoJQ7
	 ZyvNL3hS9BvoS0BmpJNBeAiTkobZ1e75EvOFbLyV1F2JEX+DZcMsXNTDCkblif7Cvwoc/
	 1sqaKioL3xPow5Cc9RpxEgg3v+BQYhnQGQJAvhOL8mf4Yj0Anq1RefuTMGCH3xcOKLa5Q
	 4x2JDOsmWm3mpq1oxdMl9YqTYgZPV1Wp24jIayyXMNbr1xXFKC3HX0PUVUtmRgf67+tep
	 XjNfUTZOqJOWdTvt5e/OwQgjEAnIWY3ziJalsL9l/sdzhp5nmRLUgiu7fmJW2i9o4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mtq5PBr2;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1A0606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mtq5PBr2
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so6782439eec.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 18:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336884; x=1798941684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4sMrnmQkSQHiVRk9ntO2tkRUZIlHUjrkVS9uyFEdEAs=;
        b=Mtq5PBr22UIYgHmKBzEgh2oGC7dB4mCnJU3DhFxKK++7BP6ESCI9vlXCusnK3irB3m
         iBUhdAlKOAzIT1UWBrRhz/C0UQLKe+BgXjKKDGRpH9cxLa9NJNb1z7MOc2186ENUEyz+
         fIN5UX6A3uGZ6LVU5onVebNrTipW0qGuKSNOi0GxkNeZ6An4iuwGQAhUqCeAU3X/O2+Y
         wSJsxYMVV+7Dcz1QAFicmRDA2abfVZyk2/D2lgD/0Jw0/wQU7ys5hmuc1qX9chI9Q4+Q
         ovCRS9LiohjsROi0yVB9zCMgAIplhhPG55Wtc6oZGiEu6dFxc+aV5M07cirkyGRnvboA
         eZgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336884; x=1798941684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4sMrnmQkSQHiVRk9ntO2tkRUZIlHUjrkVS9uyFEdEAs=;
        b=FtsNjouL6gxzWmyqulJEX1lZzX9xXr6zJm2dK23dtpWZCJPwUNdO36yYolQll72pWV
         wK850cj1pO52MVMtHLQKTp7sa8DYYtXSb0TKMObEC32yq4s921niYBD9BRiHkG9Vv/Is
         y4RDLhjRzmW+wfdWI+LWaPSehBeWycPctQ23yJ6B8uEVdpAfnlxjE+k7h3mUdL7Ef0cp
         bbt/C1r1eEXEaAqTMzLLFnEzRJrnwkXp2DYJ3MGZ0ahG7uS4/7z4l87gu3hVXkWs80ID
         BDHmf3vMGaJV4m+6i4xMPLUIm5E+tDgu6D4rrZNqhGx8wcm2bnF04mtNngEhPZ8znZ3p
         UaNw==
X-Forwarded-Encrypted: i=1; AL+hErH3zhzUzKqGAorVHZrMa1nNEXy482Dwno95bxWW1Y5msU2BfoNF5x1e/TGePUsnTChVKAd2Gkz8Qb/kiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlFyV61YI83MjFF2XWPyHdiCbQEjEtLF5U+ipOEWVVE2LmCjO+
	GohgJz3mJ7Iz09llrg/AA9DUwqqVK27/4vtzxqwRKBYZ/AOrejQlobID
X-Gm-Gg: AZFdTZcOY5d7wwaOdSPD0EXmkzIUNj+kNXAbO6YICM/aVKXJLdmKefSygt53R1luzoJ
	jGELp7AcjvPSy2IxS19a+fSOX6Q2TjHMvdwPlZvigRRlnYIUp+T/aq838lNcZAa1PyWF3xYDwrZ
	wskaVtog0QgwRorFZxTZPzQPGqBDNSaDan8FpL39hvfRoNb2ATvcDqUus9Og/xr4Z2boo/MGWrL
	I+SJq5ytWp91M/b1Pi63E+Q53h+I61unDAX9AcwJxw7KEKl0pt7slgW917/N6f8i0Mb27KrLrZi
	x1cGnUFuzSIgW22SCdMZXNq12M5+1Huxus9js8uMmqwRnsmn2dXH5wlTMr7EYNVjjV07V6yJU0t
	2ifzldfsz392m7LGI8g2WgWT6+CMf3BSmVKrSOekvh8pxZ3fwwMcsOYlUR8Fgu5LKgrnWWcNjFb
	yneH+T4VCEMLzR81ph62lQPp2Nz7htHrVV1V164OojcyGHX5mjekxE+SvyEftDWrklhlk+jF6Mx
	E7mJWo8ymeYfLguJZTP6xDgiMqS1u9qdIo5mcbMJjW4EhxDhZJjiGTL0QpZicBSwEr0IR/ddpKn
	n8Adf3OzEuXQ9QZck7VZv0GRfoqnPbFfRysf8YVVeb+rbQS8v4sevRqWfKI/WQBrStm3Qwkm4v6
	kt6GimAlRz5jn5byOfa7INjrjVbpvcY6/nE0XXQ==
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr24168292eec.3.1798336883469;
        Sat, 26 Dec 2026 18:01:23 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:23 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH v2 0/5] ASoC: rt711/712/721/722-sdca: clear jack on card teardown
Date: Sun, 27 Dec 2026 10:00:59 +0800
Message-ID: <20261227020107.258375-1-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The RT SDCA codecs can remain bound after the machine card is removed.
Fix jack teardown for rt711, rt712, rt721 and rt722, with a core
preparation patch so component jacks are detached before card cleanup.

Changes in v2:
- Add a core preparation patch.
- Address Sashiko review feedback.
- Link to v1: https://lore.kernel.org/linux-sound/20261225014939.58599-1-cnfourt@gmail.com/

All affected files were compile-tested. Hardware validation was done on
RT721 with an earlier revision; the v2 changes were compile-tested only.

Some code and changelog text were prepared with assistance from an AI
coding assistant. The submitter reviewed all changes and built the
affected drivers.

Gris Ge (5):
  ASoC: soc-card: clear component jacks before card cleanup
  ASoC: rt711-sdca: clear jack on card teardown
  ASoC: rt712-sdca: clear jack on card teardown
  ASoC: rt721-sdca: clear jack on card teardown
  ASoC: rt722-sdca: clear jack on card teardown

 sound/soc/codecs/rt711-sdca-sdw.c |  14 ++--
 sound/soc/codecs/rt711-sdca.c     | 107 ++++++++++++++++++-------
 sound/soc/codecs/rt712-sdca-sdw.c |  15 ++--
 sound/soc/codecs/rt712-sdca.c     | 111 +++++++++++++++++++-------
 sound/soc/codecs/rt721-sdca-sdw.c |  14 ++--
 sound/soc/codecs/rt721-sdca.c     | 126 ++++++++++++++++++++++--------
 sound/soc/codecs/rt722-sdca-sdw.c |  14 ++--
 sound/soc/codecs/rt722-sdca.c     | 110 +++++++++++++++++++-------
 sound/soc/soc-card.c              |  12 +++
 9 files changed, 381 insertions(+), 142 deletions(-)

-- 
2.98.0

