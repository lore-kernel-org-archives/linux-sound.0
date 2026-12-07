Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654153;
	b=1WTKM4pA7faZ4fbn+qOOMnQ144duQYWSAmibypwgyAGWY/2zIQAEPG0gfJJLOr+1VMIn
	 JcW+QAwTnr+eYLqGpK5bSZ7CtRAEHq+/ElRPpOBaWAou44SPy0TTQJM2Opw7gkbQBd1nD
	 z5+rxJOko+B4kK8v5z4Lg62X6GJWqkrrWc37rG+b6p1wCLnypP5Txdg5z03HSN62LPhMS
	 ZN3AZ8HGpFZjh1VGxNztuMWA4rL2rjw9+zwqIxSiH88UT6qVUfv5TG2EWWn1T26Pz4LVy
	 dc6KM/buyQcQqHTOt+hOiAGbviDxXFzcLJvOa1gtNRs731Rkd9MbAEla4urDERiazdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PF7RW1v1WYEYoMzVt3eIRvt0w1LxWGo01nZMepAgK5k=;
	b=SURgPEo1EfqQSMvY8onSpH67cbHOpfHLEDiA60b7CahoTtcGajYUa5n4oQsAvsYTb87T
	 Q6fjbZ6ddVnGmZPvO0/yMjY2tm4qwqDM3zcFV8kkft1L6C/BmxqiFcFVlaCkHJa3upfEA
	 YUl/uqS99upR3FkkEU9Dlxc1Rqiw4dfry8Uq2+fIfrj1ls3obSXXj706q9oKjnlrlkjuz
	 KBAv3g97uxCQ7t6bsO/7RgBtWINRmz1qQSQSZuLRoNqhBE+ys7/Hi6l93wuXrj6qa+Lv9
	 068BoFnbxiWu5WgyJoGccod9pAGPx9f3WS1AoYTyksRw9SktpdAMNE7YDAstjbUPRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8NCIIcB;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4A1606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 14:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB4A1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8NCIIcB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dff56e9033so940462b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 06:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654152; x=1797258952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PF7RW1v1WYEYoMzVt3eIRvt0w1LxWGo01nZMepAgK5k=;
        b=B8NCIIcBcWk9DQoH02GscE86yHFyLKQ/TcNRk/rUL4kYyuTina0iLVJOyvnhXKkZEP
         VV/ByoweVf0Y0b3MkBKjQP160ZcGsvcSmLbVajE1v81t08x3jbfS5W91v2YGCr8xXd9b
         PdYbaJyx0QgEyS+OjGR1O//wauQAMzRv2eis8ke5FfNrTcYn9n1BTX6SgBxQ0hgFYaCB
         vAV0WZqEpOXPCQWSn+hCZROqpd/lPzaiY1bTGvY2hb8n5CgZVNbu0LDKLPG2qm+aiJIo
         DKb64O1V1ClIx3nHSLV/E5nXiiyKHmfkXcaFI32wJHZc6C6HxhFTHfvJFzKXYtFi4i/3
         zEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654152; x=1797258952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PF7RW1v1WYEYoMzVt3eIRvt0w1LxWGo01nZMepAgK5k=;
        b=QlVWPbdXjlO2IKxxHdP84tsG2Wf29OyASYJZVBaNfsFKsdYUoM6VFDlbdmauQy0OZ8
         G9XcvQtGWwgNqUEV53Oaf4cD8B42xmx4RyoF7h37RksOJ2Ct3ZrFWJXjqC38Qa2UudNu
         yokp9yKe+7sKUSqzmPNF7K3eEeLXeFTnJWtJwPMhEMSUVmDaVXB43P/WdrfFBNP8SOGK
         SQJs8FcTw0iRH+uGuaE8kzDWFECs9oUQxWRYG/AeoHFcUvec3qRWQTJADPMfeGjh3O1f
         ImxBZwIQN+eq9T9z09/CaHUbSWpKmWi7ZUu7RGwvelxWfeAZ1MSg6EErfNqQTl+ct/jt
         /ECQ==
X-Gm-Message-State: APuU4Z9v2ClgtjnZiiUdDrG/3tkTsKdcOctmxHhgjhj69FXwywFFc6qv
	Bz63eGcQ+N+jWst3susKGkEHpEbxQx+dgzl+MpOZCIVJr9zSxw+O/XefTCeN6C4jOys=
X-Gm-Gg: AZFdTZedRWp93UW1R0kQ4+hImQE6+XBYPKEEuIVk4hfZ9zROk9f9Y0+amP72aw+SBd5
	e+ybefJrIwxqeOoXKEerputlNnF/9QUfgUyzWmhlJUAVbKV9lPTKrgqc0ikPiKyuMAgCMMaS2ml
	PIJsbRb0cC1fyYl3RuOOlwbkd4nhKiMlDMkEaHX+lAgWEct+whwD1Ps/AJL36QJLr9gB9u70Iot
	cJeLGZMhHQY2zfxqDPR1r6rl2ERq2ERRpgao8eDPGQJjOOMhFWPvhE5WqeSamW+ywsacKYaEObs
	p1E6/n9aKECOCljHkv6Ule2VQrEm/aqNGACUqye1zQgFA950p6DaFXS4c5QildF61HFnn0GQuGh
	AdCRJDZnAfyfeor1ZRohn7XLDn0RvozNtKPmPkoO5DNDyvyh2Aq2woEZmM5j3ruULmZhgeo1qvj
	7tVtfsBSqnWqF5HOYH42lxguVlGQMDq1sWQOyqSOdAXmsAB9UauScEVlFUQJJj1SbkCDPqTNkVG
	vKW+9MB/u2/Rgg4fuTJ2rS4MRShDoWgnCtb6chol0P3s4isIp4Sp8Hy0/ZrVURENfCXu5rylW8B
	NC+69WIOh3dUNIy9sWuvd7cCY2DikHWzquizYuV1ksCuUXA9fFEMo65HJwozRoN6hfIIUSX6/J3
	ArDo6BM0=
X-Received: by 2002:a05:6a00:13a4:b0:8e2:80ca:532f with SMTP id d2e1a72fcca58-8e280ca5501mr1799184b3a.32.1796654151992;
        Mon, 07 Dec 2026 06:35:51 -0800 (PST)
Received: from moneychan ([182.234.157.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef66sm6049242b3a.10.2026.12.07.06.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:35:51 -0800 (PST)
From: Hsinyi Chien <suzu1dev@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Hsinyi Chien <suzu1dev@gmail.com>
Subject: [PATCH v3 0/2] ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C
Date: Mon,  7 Dec 2026 22:35:37 +0800
Message-ID: <20261207143539.19750-1-suzu1dev@gmail.com>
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

v1 put the GU605CX on the power-save deny-list:

  [RFC PATCH] ALSA: hda/intel: Disable power saving on ASUS GU605CX

Takashi pointed out that the deny-list is a last resort and that a
codec quirk is usually the better fix. That is the case here. The
pop comes from the headphone pin control write in alc225_shutup(),
not from D3.

Changes since v2:
  - Patch 1: add the Fixes tag that the Sashiko review pointed out
    and Takashi asked for, and the history behind it. No code change.
  - Rebase onto the current for-linus.

Changes since v1:
  - Drop the deny-list entry and its DMI match.
  - Patch 1 makes alc225_shutup() honor no_shutup_pins, as the other
    shutup functions do.
  - Patch 2 sets the flag for SSID 1043:1034.
  - Use my real name in From and Signed-off-by.

Patch 1 also changes other machines that already set no_shutup_pins.
Its changelog has the details. If that is not acceptable, I can keep
the change local to this model.

Tests on the GU605CX. Unless noted, iLoud Micro Monitor powered
speakers are on the 3.5 mm jack. Each run plays a 1 s tone with
power_save=10, waits for the codec to runtime-suspend, and records
whether I heard a pop:

  7.2.15 distro kernel, default            pop     2/2
  7.2.15, hint "shutup = no"               no pop  2/2
  7.2.15, power_save_controller=N          pop     2/2
  7.3.4 Arch kernel, stock alc269 module   pop     2/2
  7.3.4, alc269 module with both patches   no pop  2/2
  same, with headphones on the jack        no pop  2/2

The hda trace events were recorded for every run. The stock module
writes SET_PIN_WIDGET_CONTROL 0 to pin 0x21 twice at suspend. The
patched module still sends the coef 0x4a toggle, the HP amp mute,
EAPD off and D3, and no pin control write.

Replaying the alc225_shutup() verbs through hwdep on 7.2.15, with the
codec kept in D0:

  full sequence                            pop     2/2
  without the pin control write on 0x21    no pop  2/2
  without the coef 0x4a toggle             pop     2/2
  without the HP amp mute                  pop     1/2

Shutdown and reboot pop with the stock module. One shutdown with the
patched module did not pop. The shutdown checks were not traced.

Limits of the testing:
  - The patched module was built from the v7.3.4-arch1 source plus
    the same change as these two patches. On this base the series is
    only compile tested.
  - Headphones were only tested with the patched module. I do not
    know whether they pop without the patches.
  - Not tested: internal speakers, switching between the internal
    speakers and the jack, system suspend and resume, and every
    other machine that patch 1 affects.

Tool use: v1 was prepared with OpenAI Codex. For v2 an LLM coding
assistant (Anthropic Claude) wrote the two test scripts, read the
traces, and drafted the patches, the changelogs and this letter,
starting from my request to try a codec-side fix. I ran every
listening test myself and reviewed the result.

Hsinyi Chien (2):
  ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
  ALSA: hda/realtek: Fix headphone jack pop on ASUS GU605C

 sound/hda/codecs/realtek/alc269.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)


base-commit: 6d26ab8551001ce0e6b9f8e916c4847226e76234
-- 
2.56.1

