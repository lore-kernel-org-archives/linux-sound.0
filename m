Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207554;
	b=AlkCb7Nt8cfLskWXLPHYSE5/DJPYtImYx78rikkptCnWoAtIxiQyqPC4BM3MDL9bVvxM
	 SBMfk/QNC1yx5wl1jtVWS2U7icrP+oL39XulkYr+ByJrzdJUti2OaUXiviRhIcRbf90ik
	 y7iYI4C8BIuvUn+sp4EkmSi90TfDPk7H8XsJUQHA+ORugDNbhsp784d8ESOpEyenyK3m/
	 rJBoQdcdsXjWIwbuDJSux/g/fpv9Lx/8VNEUF/1tiOJhoHWcf22N5hWHCHJyDZy/8eB4n
	 zl6ApIv3wfUbMzk6hTIeGoJM9enJCV97Q2CxlVBoB+K/5IDsBpSP517jBJam/FmROWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XpBZU8EHnjavy7yLOnQZqVUxMnYPzFQ8YIClCw8NI9w=;
	b=UttPYlANAag5zrMLJJuMTFfv1+O9++piEvQwopiFb1uWj4y9svOVPeGAr6+FnZ4+MQfg
	 DhyHEsHPo0RLmZJmcutZNiMacQ+1C6K5u6LHc3cPwIuPPMLyTGAEfaM5twucdb4UV04vF
	 1ECi26uGdMsdcT360R3d8ISkRpiMJJYjpxsBgVi0YYiU+EAA0tKJuh0rWydAr9ANHyjdJ
	 TPD/5DJd+LxNphmL8VpGYrfNX3b2IiMf01bc+LvSJmPQ4cKOVDVR59pO3zFeAwKyfMDxI
	 bWIQe27rTTwrHfSBNaQMF+UktnxbNTpB2n9ojGV03GGwYNOmLS2ur1SqmOqFlTEqFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNLWdVe7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE25606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNLWdVe7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce28383aso2183624f8f.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207552; x=1798812352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpBZU8EHnjavy7yLOnQZqVUxMnYPzFQ8YIClCw8NI9w=;
        b=PNLWdVe7rcZp00cj5lQ19RX6y5/K8QPdkaw+m5ICZ5Tn7zOOY1+mI8g6+G4ZGNV2Gf
         QOTg544/blC2b2I2wvgpYAmtJ+iUX5P/ijxBeJimpFRpGNvR+NJCUZJBfm01heOdjiq1
         tgNQYEN0w/Bl5hp1rWX/sm6l9yYwbyAj8kWSE2Hw6m+hBB3x08dCDLQ56GTWXOMI7QIW
         xWLHtj4Zj1cqtZzYJ3H0h2OC2VXv7GHhvfoBDCalLd/P8haoIOGQiocSsk3ukOfD6XKc
         TRyF8S+Wcij7tzTIcaMujg0biAiUSRSUVaMoubUH0IGLuAf/6awmW0piiqSQia6CPftl
         VENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207552; x=1798812352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpBZU8EHnjavy7yLOnQZqVUxMnYPzFQ8YIClCw8NI9w=;
        b=2uPa6J2RrWLala2uuEjkKd0q1HvjOUAky5of6y0vuilLrZos4FalrQkJ/reo6APQEy
         OUz+QoKj+2/z63r0Oz4DpLHv9gV29N40pBuwSMckyBxI56bVaMEyk1sLhUKYKuoLisFS
         MLH2JR+SsTc3rvckWiVXHVAUDMtBPaG4vUZSvqrSCthtpVVFRRcPZBwuf5XIpyEO5OdE
         uZet3MIaub7BRvasAshFkePQ454CCLt5HtVlCZ7tur7EKJzIPQ265RpYyE7Y3wyoTkkh
         JrDk1DxKUAG7fcHsRJPn3X8zMNmSHEfkka5nwbDoHd1bcABKmBDANbFIXNskrf9aMcJi
         Y0fA==
X-Forwarded-Encrypted: i=1; AL+hErGc5EAObbqqOtb0M5s+qtlQ4z45Y+SGKDKTqm71X5CSy5JWBJ2eTuDBxPM/lHREQG5hZmYWjYBevpUWUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHB0AlDqcubBLRvnPOSMUpv2wZBH7KNyW5iaUhlrXVQ32JWAcx5
	wgYw7kvBf2ZrhqjvfRnOYSl7BCrqnckk7z4+Zo38r1ln/Nv5PLhW9mtP
X-Gm-Gg: AZFdTZczay8UzKT0qFsJ4DmZpWC2YeoIvnn3vQTW6PYNig17kivEQUfFeWf3yF85r9R
	idRcXr2zN0+dYSUfJDLNzwfQ6DRzZ0XaRdSXuCO7yon8Zu2voLX0ISaCck8XKVL3VWIWJm1CTrz
	IPX6hPVTW8PWTkDcsSjB/KbHXlUg5tnf3HOS0EkahoPvn0AN0JtRgBXP/SyIDt+860HV3UAjaAs
	f3WpPxwZXLL7cB/Kvm9HOW3f1Fhb8WzAc80WlNCj2sVoSAlSsnlbYaR1xF/2vtbCx98s2IB/n3i
	OzJh91alWJDD+NLz4woNnFA54toUiH6e/B6hRriIIPqD06k25hy5/FdjiToPguqTd3S6fxYVSgD
	Ld8Yzs9DfwDb+vkec6+inudb5i3l66S9mzAuk3epBWD3qMbCnCLpIp7O1jdHzLbgcOc8lpIYib4
	nCtki+Espa9XxoTZGnnaeYib1+kzF1X4Y4jJBQjAox8cIijY1atfbS/cCGFjBp6YcpG25qqP1zj
	Aix61k7Vjz2AhxjBpsTZo7RG3e1tYH6J+7rSEqxnQOv2aPkycderUqNbyW4286iWxbacXjbGaqP
	u7s585OQqrT+fPhiaCuyouo0TU0QSjAuThUYlYKT5W7TQrbTib5ucmuXqAGOOAnL1kTTyDqWxZe
	HqpInv1Ih1m2UIpbYHZ+Za9FlQfcXm8s=
X-Received: by 2002:a05:6000:2409:b0:4f1:51d6:938f with SMTP id ffacd0b85a97d-4f151d6964amr7243120f8f.12.1798207552383;
        Fri, 25 Dec 2026 06:05:52 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:05:51 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v9 00/10] ASoC: Yoga Book headset buttons and GPIO handling
Date: Fri, 25 Dec 2026 15:05:35 +0100
Message-ID: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Lenovo Yoga Book YB1-X91F/L uses RT5677 microphone bias for
TS3A227E headset buttons. Restore detection after a headset swap
during suspend and restore the amplifier outputs after codec reset.
The companion platform series instantiates the headset detector.
https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/

Please supersede v8.
https://lore.kernel.org/r/20261225024641.786815-1-mauriziocasciano7@gmail.com/

Changes since v8

- Reuse the card's instantiation state and try the card mutex
  without blocking. This preserves the final DAPM sync ordering
  without a second card flag or a new exported symbol.
- Restore the retry budget when the card leaves D0 after both
  interrupt latches have been read. Bound recovery during bias
  settling and restart detection after an aborted suspend.
- Preserve bias during key disable retries and report a confirmed
  removal if those retries run out.
- Check for an active headset button supply before DSP startup.
  Unwind boot failures and notify waiters only after release.
- Restore codec power on component rebind. Propagate GPIO chip
  registration failures on the Yoga Book. Shut down both speaker
  stages independently and avoid replaying a failed amplifier
  shutdown after reset. Retry transient GPIO restore errors.

Built the affected objects at each step on sound/for-next with
W=1 and Sparse on x86. Cross-built the core and codec objects
on ARM and arm64. Also built a Linux 7.4 integration kernel
with the Yoga Book platform changes.

Linux 7.4 QEMU checks with mock I/O covered jack registration,
suspend and resume, read failures, late attachment and removal.
Separate userspace tests with mocked transfers exercised retry
exhaustion, DSP ownership and failed GPIO shutdown and restore.
The YB1-X91L headset checks were on v8. The v9 changes have
not yet been tested on the physical tablet.

Sashiko reported issues in v8. OpenAI Codex assisted with
analysis, implementation, testing and patch descriptions.

Base commit eaaf7f79bea5c7341e435014631eea2bdba91ee1

With Best Regards,
Maurizio Casciano
