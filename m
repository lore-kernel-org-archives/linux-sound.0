Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544821;
	b=zb9PHwqzZfqVSwegnxawZtdnSIEqm07DfXgOBa/4GCWGdYShcMACCt4XDwuwIC8F7Oo0
	 VpKPR14t5KPThqOkzWaDzUP33lYisNJ8ba2jCUpOL6qX24+WOdvEQChs+D7jHNgfPXQdw
	 xXxA9sP9UY64dSiJEE1/Z4+y1aCudCIJ7tEMkup4SlTJ91h9vlBBX2NJLzgKCcAbOkQrz
	 3upXxIZ1Big7DoMSo6MCbnRHzi/OOXTCzVw1L2t3Py/WRLK4tQMJczzXe77uC5pF214h1
	 fv7OIPnVc6RssNKtcJmLu6LPQY8eanjF2doG+MR2acjqMwFWDbibhWb9Enp7j9YNg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
	b=ivSjUnfAJSuftYUF8Q6wQWYy6SO7iVaI5EpDnOzTBfQUXS40MoyGvi/RDSL5KBQOQ9Oz
	 ewDkArSAA1m3/cid8gXMhGKJ7sacR0PuV4sMWJG82uOdgNu/xbelDZcMUOsp1Ln9rXsSX
	 v3bZQgNB+J6Nhop77ZlcG1qaHYocJH2hcnl772y+R8YpEqRSk2Q2gmP7TvafDQaYq8RjH
	 TaDTIqFVffduzonbrCTjAj18h1cXuBeg6qbbC+zx7Tw1CRscbueF9hjr8IqJBsGxGBPK0
	 ymg7lwn9DdNnF8aMi9t5DG0eurpM+Z2c30lnKeFSFfnbawxa4lKnYelZNmjvMeYtnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BU3zmhk0;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA5B606A330
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 11:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA5B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BU3zmhk0
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15e363f36so2508470f8f.2
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 03:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544820; x=1799149620; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
        b=BU3zmhk0xOYnkIeoeO1isjOhKevS9pFyCbKYhsmlugPaCgQP8JpryVgfCTx3Xh3vct
         QcpTFYbBUpxGtSGI3CYBqq+0DsDQOjcuBCw0dEvPDUT7lR0qPfgf0NntWzWvgT7aEO+V
         JRB84qOWvaQMR1SJlvz57mB/4SLilQaqfniL0MpuSmYiTnuyhxztxRbtxnYAPdoIlo89
         Me/IlPyAsvbZY9fUVCuni8YCz2M2t9LTruYr48zu0Puam2IdaTHSb+QLQscMCSMxFJWd
         SkUY4aTTnB9ZI4pB60D3+ASK1Gi1XGfR1p/BQ3xk8CT+dXQ0SpFPG6PSimi7h9LU3DFh
         wxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544820; x=1799149620;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuRIVdCaNUOT1PnPAlHwyWEDn6A83MOnxEhe1UArcLk=;
        b=QY2MSx74m0nNFztbuvkFDzqxPOXN/OAjrC+RkZDGO+hFVKq3GqMewgxZwRMLmSz5m/
         ICMBISWpPBObh/bIw3gI9Nm1vBiyPE7Kru5ZEMF1XoA7pHTcM817BeUhTcxRnyNeEKLw
         hoCxRCDyntf9ukJx3wvO5SAEdWxluIb8hqN8E9x7sjOoie9pubkeILE+QVB1W/GVm8hK
         kWU1WjyfAuUZ6hMb6KzVLeju8bWOaA/lkuQ7H07RJu5ZRX4nJ7Fk7/CGlljlsBKex+IJ
         AzKQk5sUP48P8uXlWlFjgrceRT1fSqtdYbwVKGp+OrnThEzDpZFQ1x0AYGrB6scOImkY
         86Vw==
X-Forwarded-Encrypted: i=1; AL+hErHTwjXXDgdyreOQG1QTS8eQC0+K8h5MK6SfAnWYhcKO447ovj4lwNVTZCjizSM07NW9VtD0VEid8lNHgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMYdwdZ6ttvyZ7JFIPW51J+1YbTueRUVlVEfwim60FLOn5oZ3M
	Nr5wi7zFSE5YbLQqg+CgdDvhgsoKRh7UgjTPX7xLY+FXj6ParxSHXdDKnkKGyECNTOA=
X-Gm-Gg: AZFdTZc2bqu0eYserp0bLe7GJKplPUgtaF0QsN3teRV1n1sMFfYtlibFAY0I6bKjQk6
	dKgt98ed7wbZOSPuQG9MgtL9yRBDJRmQyF0CXYJyOUDEMG656TkdRrANPSpMDJmAPlJOj08AkXP
	x9wVIcqXMHnSWLUk5Xmb+PatzPpUxphC1cEDQhZ6kIkia8iW/h18nyzucfAeLe8Zkaf7VoIVhTU
	0igCybE++mLDBkhGj1CgTSXiYbnCi1fpaezxJ9EELZPujFYoQYnD/NCXAgwsVfM2nB/10BPGXBU
	9a9GqeeL4+q79gduH+FICWJ6m8WQ4fdN7xO7I3eiZDrz9d/dhOTgICPbdz6sU8eDlWwjaDqiyZ/
	4IhwvAua5qWtSuC1Sl8ItNyR8Q/sbVzaY8VHBHQED4B1bVBQAh+/6dV0U4Vh13EHttygPjOPkLB
	wvUhKM4STfyiaicqw0xVz23mJRGS+hwVeB6GvMM7NQHacKy8DehW1+Kbmk9PSZ8qzi40oJULkRF
	IXSZGmFG1HEtfuttcBcsL0OhH0iHc/Y+HXym6GtuAxlXLjjMwHYKu8YaCkWYP3ySkTy+sscEgFq
	QS7Is9CaMGEhX7ngOSg6IBkN98uKHCeMqt7y5GvcJ/Rvg5JEthmTkJHsODTwj6+JIFR+Zxyi1BE
	8gp5qsV4FJR25fKUAWS4fPdIT0kDCkvanHJtRdRGVokUF3hwY5FdvL98Pnw==
X-Received: by 2002:a5d:59c1:0:b0:4ef:d91d:1d15 with SMTP id ffacd0b85a97d-4f00e1e5a49mr33898765f8f.55.1798544819683;
        Tue, 29 Dec 2026 03:46:59 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:46:59 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/4] Add Amlogic S7 TODDR and SPDIF output support
Date: Tue, 29 Dec 2026 12:46:48 +0100
Message-Id: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBA0avIrB0wUYz2KtJFTKbtFGokY4og3
 t2oy7f4fwOhyCTwKDaI9GfhMGWosgD3sdObkH026Eq3SqsO0yxLJPtDMWiT54BWgkNqnDdt3Zu
 q6yHHc6QXr9d4eN6WNH7JLecN9v0A9KISgXoAAAA=
X-Change-ID: 20261218-upstream-s7-audio-asoc-e4cd76397089
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

This series adds the Amlogic S7 (S905Y5, S805X3) variants of the audio
capture FIFO (TODDR) and of the SPDIF output.

Both blocks moved fields compared to the SM1 and AXG ones: the TODDR
input select, and the SPDIF output channel mask and FRDDR select. With
the existing compatibles, S7 captures only from TDMIN A, its SPDIF
output is silent, and the SPDIF gain switch stalls playback.

---
Carlo Caione (4):
      ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
      ASoC: meson: axg-toddr: Add S7 support
      ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF output
      ASoC: meson: axg-spdifout: Add S7 support

 .../bindings/sound/amlogic,axg-fifo.yaml           |  2 +
 .../bindings/sound/amlogic,axg-spdifout.yaml       |  5 +-
 sound/soc/meson/axg-spdifout.c                     | 82 +++++++++++++++++++---
 sound/soc/meson/axg-toddr.c                        | 56 +++++++++++++++
 4 files changed, 135 insertions(+), 10 deletions(-)
---
base-commit: 1d4e200cbed2c6dfd0a2e1359cb5daeff34c9c64
change-id: 20261218-upstream-s7-audio-asoc-e4cd76397089

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>

