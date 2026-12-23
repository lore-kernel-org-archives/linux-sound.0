Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068047;
	b=WUOKidnYYP9k8OviLN+ixYO+Fzqs1JZ6nag9IWRgZ7xL6zBG3GFql6jF67N3gYYS+Qhr
	 HrVOQpoMHMGBVLAckftWeEf5+l4m/WOvi147rcDSh2j+oQA4M+ZQeZ265YljW3OR0qwkW
	 Pyk6RLrjh7L4Kelca+dJ3hJCnFet6BrzoPEOVSKEbeDT45kC0IgxdBnF6Bo+0peA97EHJ
	 VIpHdG91DLQweRi416Q0oz8Eeriunvv3Y9Ez1IaBLn/U+URcC+rJOT4VxMlAlyiGuT3mC
	 4TgTY/2XSAPBwLO9lwUI/CemYqUeYhLRRkAj5ucKcWcTmr+pqcO2YxiidvOADFGmXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EVbrWVhy+pD9rW45LaKhclWmLJy/vFsrZI9/ZITeefQ=;
	b=tLuqePwdqWKCwiewk6JhlxYI+4WEdEsQW+4ssbOlCkYLJRtxdNy8rAUug0AxC7zBqiWq
	 4ayQHNP1Yi0vfXjluLwXScgCHaNpkfyhVPJgwkAzxriBm3nEE6Cp3xGputliahEaJw2jQ
	 U/+oJAVTviJmXcREHVy4FtdUqUpbTvMq7Hb9jR5R/Y5hsSCEm8Bi1UxIJpRr5nOsxkEsV
	 QtjwrXTLDAPpkD96dBO9a0EC6vF2XqM7MwzeD/zaIy4MWl6qawPta360dwLqc5SMvbajw
	 jYNi/ZCFgBXlvqHVT8hEhSrcN2aWK0kI1umFDOt7jDw57iUWPalPfggN8XNHQg3saJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01KlGMFI;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E446606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E446606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01KlGMFI
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1454949f8f.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 15:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068045; x=1798672845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EVbrWVhy+pD9rW45LaKhclWmLJy/vFsrZI9/ZITeefQ=;
        b=01KlGMFIW9Y8GSjcyP3Q2AHm00Bx4kW8ZqXVZFXF7047kNLL+Aq4b7r4oU7ZTdkY9W
         zfL6V3OpEFcCDGccXEnMVtVnAyPf+VIU9W1ac6q2zmFdzByEzUyP+jgMa1Pd6hfpWMX/
         wep5tE/xK3jSG8VMQXAQshBAqCpJLRK00Rf2S1Z2kqyK6E6M0KsZUOc0f78m7yCSgs2e
         BrbKpoHH4eT/nwIbYLYLduIKrsu6pvVtLKz4yTqrlhLDZN4mUJjaJqdF4WqrshFCGtHI
         VAXspsdWhlZ5QDcVR4PRf+RyMfDsm6UWbTtWjPgtxBDts+Yl5C+4dtZvFvX5sy243Owf
         ByiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068045; x=1798672845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EVbrWVhy+pD9rW45LaKhclWmLJy/vFsrZI9/ZITeefQ=;
        b=a0CO9n3H51z+amere0ZBsrgoRyEhp00EhuCiEerZgO35iRncwLa13hjur1m9CQU4kX
         LHbNbUEXrQPvg8vutZtYjG2NS8JK7i9nmn1HmYMeeeJhfAeOD7BgXHYvpcwxReAPcQdd
         GzV8xgSGkiyYmDauL4LBQNdaR1sU4o6PsP2dqMWJXRBTPrHMX+mpzFL5XMKWo5IqrPAm
         RV0P6j3ESFASOWlwG0j+hBI29x45Rgc1ymc7kd0oXTWAuUJ4xzy+8haVuS8SVyJbBunQ
         mjtsbMDVQyoLA3pw9fAuzTBYEy1yD+npcvJla05IS8v4EbETHG8ZpUCwkhqPZF5BxnU2
         lxVQ==
X-Forwarded-Encrypted: i=1; AL+hErFh09uP7yP/8roUcGjN4x2Q+updMakJkFT3M9THTstaLiqVfyJ58QxIHRVI/zqB/AbivluqVMmA09lmsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLV2brls3rce4YdLZUOXwnNYgtINcAwiOmCmCdiX8vQZ4RRGg+
	c829vYmY7xFazHewV0czkDz9Oeu+OUU/K7yBtDUyFW+scAZV9PjxWT2p
X-Gm-Gg: AZFdTZdhlgbXn4WFRgRu4gV6Ja8MqLe1+KmYQ/xpPrJAd3YxCdLKN5m8NEY0lgmzRxQ
	Jnpd9FwPXH8rIfqaoN3IDLCy7pZ9netQkr5KvlWDVL4a5Fg3kJpgGfRQLXVYLgvyBLhj/g3MxEr
	eE/0LugLFmNW9E3ik5CIdaVLFvX3NlRW/UiEZ/qOJ+vMxH9NC2Ob4mFtm37iYER9u6/8w4rtiya
	cN939LlRX0r1Tjkhz4m0UeHd4Ta+a4qEXJY3kvn67Dtp05Etb8HUgi8jLvjgv/zvDloOpSpoeks
	rFX5EHVFk5TdIYgxGwuExhwKj0UqJdkpORqfxkxuLdVE+xcrq7fh8EQ51St9fNP51QWifBX2dmQ
	Jm2DKhTsoZuavuR51tGU6/Bxl2T7vIzSUmTcV1jjcb+N3nb2Yuhgtm27P0uBBNvLql9KTqmjsFQ
	Bz6QHE7evEcSHh0Yh2bRwN+0VxqpcFOXEu7nmbnwk0La2UbZdKHjZEQIAvP2g00Wt6ccCip3Kjs
	ftN2HhFDarJp/lBMtnh25TppIvm7JW5sWvddic8CL7MCjYzJZ1zR4EyUY2P2wv3xS3T7bgr5KeT
	elF8tg3rdBajN7qKRpl+Pssz20vSWIn3LbO7QbnLAK8rEHGMBPtYsD7zc7hWGe/hYkY+hnFZVW1
	zBmjb7GQPy7WJwuV7CPKsC5fWUMQ+AnOTDSlZG14CSbk5FoP3HaTqBMjG
X-Received: by 2002:adf:f291:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4f00e1e70famr8913281f8f.57.1798068044885;
        Wed, 23 Dec 2026 15:20:44 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm13994703f8f.15.2026.12.23.15.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:20:44 -0800 (PST)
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
	oder_chiou@realtek.com
Subject: [PATCH v3 0/5] ASoC: Recover TS3A227E headset buttons on the Yoga Book
Date: Thu, 24 Dec 2026 00:20:32 +0100
Message-ID: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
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

A headset swap can leave microphone presence unchanged while the
TS3A227E has cleared key detection. On the Yoga Book YB1-X91L the
RT5677 supplies the button ladder. Enabling detection before its
microphone bias settles can produce spurious volume events.

The first two patches handle switch I/O failures and headset swaps.
The remaining patches let the Cherry Trail RT5677 machine driver
request bias checks with a 50 ms settling interval.

This series supersedes v2. Please review this version.
https://lore.kernel.org/r/20261223131413.3654591-1-mauriziocasciano7@gmail.com/

Changes since v2

- Recover after a read-to-clear interrupt with bounded retries.
  Keep the jack registered on transient switch errors and report
  the accessory before enabling keys.
- Serialize jack handling, tie work to ALSA registration and
  disconnect, and check for swaps around key enablement.
- Check RT5677 power registers before and after the settling
  interval. Sleep during VREF stabilization.
- Stop key detection before card suspend and poweroff. Allow
  suspend to fail if the switch cannot be quiesced. Restore
  reporting after resume without registering another jack.

On a YB1-X91L running local Linux 7.4 with a separate 2.7 V switch
reference setting, three s2idle cycles completed. The Blukar worked
before and after a stationary resume. After swapping to the JBL
during sleep, the switch reported headphones without a microphone
(0x09). The driver left keys disabled. Reinserting the JBL yielded
0x0a and play/pause worked. The reverse swap during sleep retained
microphone detection and restored play/pause. Four presses produced
four press/release pairs with no extra keys.

In a separate Linux 7.4 cold boot with the platform v4 settings
(2.7 V and 1000 ms insertion debounce), both slow JBL insertions
and a Blukar-to-JBL swap during s2idle reported a microphone.
Play/pause worked after resume. Earlier tests showed spurious
volume events on removal, which this series does not address.

Fault injection and hibernation callback checks used a software
fixture. Dedicated volume buttons remain untested. Keeping the
codec active with a headset attached may affect idle power. This
revision has no new power measurements.

Sashiko identified issues in earlier drafts. OpenAI Codex assisted
with analysis, code, testing and patch descriptions.

Based on fb77217c25b3dac0d19830c2841c17f2b5287e2a.
Also checked on sound for-next at 8baff53197b8.

With Best Regards,
Maurizio Casciano
