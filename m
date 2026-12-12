Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049054;
	b=oD45VVNBQZQoI1vGqmMqTPek7+3Iaj4BbPTS25TcHkXZEflI4FICo4Dlnh+TG8258513
	 yPQeIUnTsz3K0dwTlutdrI2pZ22QiDv4k8a2rCOZKikasmKVurEDstk/kNk9GyE2Vf1Tw
	 UqQ2uRsCxI2IIYBcx/RWU3eydN4hrq6qG7qN3yWvP5JJ9wFFkH0TQ0pvkv1zG1Ovd/14u
	 ojg5kPVOj7HbyiZvMcSic/GxT6riOJZUKAa+oU+3Qs5Fvpe4WwX7vdAyfIp88ZhMQvaR8
	 9cu3qADTaK1uZYWNIFuRUNx7xdKkizIPmwv4a0EnFyJUZiZg+KOypUl1DiaEPs1l1Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=so5pjhrqYZd5Ww1ixWFdD1MeMpMoMAJiKTvGSQVMHTo=;
	b=x2WIJLbCCqOWwKW2sR8LhFbqsXKyCjXdFY10b7J3flCZDlrqfAMjsH/vj+CpXkTeVYLz
	 rS7HyMOdoHAnT/gbnO0TJ7rT0E9ZBjTqgWFl1GfyaWyJyGqXr/FNvULxlguHNKLVxzmCy
	 B5FbD7zcqlBtHhK2rcqJBgY0VSc5d0oUYgz7OtkS+fDNHlWT6OUcUt4rUaFMYo48+UKh3
	 dqryBUApV5hfuXNy4QmVNi82qHVnilmFwBf7gEMbCFKXrHrf5hS9t8Sux7gv7qtP5Apvl
	 owdruhLDIOdM8RvsWRCoT9/cjRqUpSbsJGtJrD6N3OYH+/wiOTp/jbU7uLubKY4St9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnBEQPDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A34606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 04:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnBEQPDN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso16434785e9.0
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 20:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797049053; cv=none;
        d=google.com; s=arc-20260327;
        b=dqAszSpiFEKpE0BdpfFLzNkSxhb0iQ7PyRMXBZAkAAoQYI+PeBDDDhAaYhvcrlyEA5
         L1TZsMUww0cDKEWDlD+A6/pklsmu4h7iVRFgFwmrsLaRXBc2xVJogqA1EqDPbZD95H3H
         ndRfodTYH2asV1LS6TiD0IeESZo+am2F4rL99EplxSsn6HwtFVi+gaQz3KNukDSgEoHX
         BPhIBtkLg4neVoRr+MO34O1grFw+5A2Aw58l2H9b5I0izeUTH338mMTKlfj7svmqKpLL
         7ZI1rfgNVvJEZpKo44O4qmQtr+OWfWW3qIdoGdgFVlIY4dfvTz7+NFgNtXbVL9YFT5ju
         GhHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=so5pjhrqYZd5Ww1ixWFdD1MeMpMoMAJiKTvGSQVMHTo=;
        fh=aAjySkCCJ0w505SsLN5frkjdB4MN2noKaJ5lPmOKroY=;
        b=Ydo8JV4Utgzob1+ueWm6q2SzOOCFbqG0zhuK0olljjr1OORBICVxrKWu68a6fmy9r4
         dXUMe2MUFssq7g5Q2aiHO+N48prvJlnyJWVlAsosKNjZk4KOpUPDlZzHzX8hSAo6UUr6
         ucBwivwGmrFR/G1U57VTs99HIMgqnhlKRi72HqgPqv2OvpVdLzJzY0PvEGfnJ0qZJbka
         06079DTcF7gbgsuPb+NZq2kxvbNSUqJvAvZpOmKH35HnGejOv09Yh2XE+7VWFm9Y+bab
         TxiuS9SiPBGYuaUXS5AGayyLQNgpMbMzULWXPWc8pOWQ7RaBfoup6Fk1AkYptZ67edlb
         JMMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049053; x=1797653853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=so5pjhrqYZd5Ww1ixWFdD1MeMpMoMAJiKTvGSQVMHTo=;
        b=AnBEQPDNf6X534nyv7M0Yv2BiTlcp4DpyYEGnyPYLYdcznlkaeQxrCZk5BA3geIxgp
         WXxftN9OnDXrl1tvtAHrLGBhIZHohO2NlFIX5Nwn+yqHMzGWgtJl46isMd7gS1EuzIZS
         J48mgFQ0BzYAoKbCxu/wlGDLDjo9fbR9frMfzzXPpPGl4eKePX3RSKYY3Tz6TG6vRPuK
         88V25ApK/KFIa0D5Pe6VUFqlxpvjGIdbeEtn0bN180373Cp7BQaY6AkiBjpi0DzQ1iWp
         TVuGVQux5zJPsFxBHLloQSjG+gecbs1OlzUICx+Lc7HWE95eR7qfiDQfOYtDSOUpILkw
         0XSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049053; x=1797653853;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=so5pjhrqYZd5Ww1ixWFdD1MeMpMoMAJiKTvGSQVMHTo=;
        b=zWl5ASgkg6F5sA9sCKkWF5HBFFAKJxCzMwe/x+F8A/WlgLA0/zAAWGF8KTcINl74PV
         w3ACqJCMZgxuNLpkMzt8TT5XRokWPLktlGcM8Wqg8UCqDe1Tqr3YmIy8yPzJYL59/ZG+
         hMWiaQwgFd2u728umbi3zbCVhfWP0OomoOAO9/8WYzLxqkSYUhjDc8t3U5CuEZ41ER2L
         K3hrRzbFUsUe8Y9/Bj6rnDyMNVaNgnMa+bPnYRI90MLNqQn2QAyTn72lQyhmxQDvHloB
         mJjZtXbInckq2M5Vo28kY7bfKlw4KlPqilYl6V6XlkGAKsjLkqt/QEi8jc2sFQpJbVId
         U57A==
X-Gm-Message-State: APuU4Z8VQlpqV07wAScRbWOEpwwAI1bOd4LP83cau6mVPfwqFaVOvkuG
	mOMv/voMZwvqXUaJw7nwFscIl2sDGuY2CJ1sHCFLPpVla9S30CKGiQRFOvixC27aBLWKVw+zajA
	E1d8/aaZD/3WnVMh0Eglcxflqe1ysaOgVLJwCDOE=
X-Gm-Gg: AZFdTZcWNg7ZP6S3U0sYuIKx1sO2khUYxFEjbYE7oVKbPmi+O607npXMVPonZcDPPgS
	YKFI888vEevfQZNhCtoHYBiuBtT+BchJPj2EyWo5rnXgsIApKwBsIctQR6MiCD/ISl5b8L0HIGA
	hivibAMvEyClbOtXUdufpSLM7w6HUV93UptPmGFow20lfKTjvRBBu8icOc9IU8ZqTRnBScLjtmD
	o+cTX5TScuNaFlQMJJTBsO3GDhPdkXxp7RMQyu0ANfzYkq2GF/h0AxO3x3YFSOA/AuXCerFL7Mq
	TcXNg/w9Hf0hu56bxduGg4+O8TUK1Od87M1GOPN9C1CUNzZAxHcuyp5QI8n9yMlB/N8reNYbigp
	8/2DEuw1nz1cce/DvOiWASOKd6EQWneAT
X-Received: by 2002:a05:600d:1b:b0:4a4:4d57:8487 with SMTP id
 5b1f17b1804b1-4bc279f8277mr89300735e9.5.1797049052471; Fri, 11 Dec 2026
 20:17:32 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aekkapob Pangtan <not6248minecarft@gmail.com>
Date: Sat, 12 Dec 2026 11:17:20 +0700
X-Gm-Features: Aa3M54oHRPFsp__zWTThWRLZUux9FCsfCBZUroT4K0Em9LJE9jAJDcAmtFVc9Jg
Message-ID: <CANz07AGwwy9FaFeGYr4gbwrWyr4SSZbZWh39LjnhHZB1egxWCw@mail.gmail.com>
Subject: ALSA: hda/realtek: HP Victus 16-r1xxx (103c:8c99) headset mic not
 detected at boot
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.de
Content-Type: text/plain; charset="UTF-8"

Hi,

The headset mic is not detected when a TRRS headset is plugged in at
boot on an HP Victus 16-r1xxx (PCI SSID 103c:8c99, Realtek ALC245,
SOF sof-hda-dsp). Could a proper quirk for this SSID be added?

Setup:
- Fedora 45 KDE, kernel 7.3.4-300.fc45.x86_64, PipeWire 1.6.11
- Codec: Realtek ALC245, Subsystem 0x103c8c99, snd_hda_codec_alc269
- SOF firmware sof-rpl-s.ri, topology sof-hda-generic-2ch.tplg
- Headset: FANTECH Trinity MH88, 3.5mm TRRS plugged directly into the
  combo jack (no splitter), mic switch ON

Problem:
- 100% reproducible with the headset plugged in at boot
- Headphone Jack is on but Mic Jack is off. Mic2 Stereo Microphone is
  not available and the fallback is the internal DMIC
- Unplug and replug once fixes it until the next reboot
- No hda_model option is set and the boot log is clean

Tried:
- hda_model=dell-headset-multi makes the headset mic appear at boot
  (Headset Mic=0x19, Headphone Mic=0x1a), but the internal DMIC then
  captures only noise, so that generic quirk is not correct for this
  machine. I reverted it.

Note: the symptom looks similar to the Acer Nitro ANV16-42 case
(ALC2XX_FIXUP_HEADSET_MIC, bug 221623).

Full logs (alsa-info, dmesg, codec proc) from an unmodified boot:
https://gist.github.com/not6248/a13b56ef317ab561e904634fdce8acca

I am happy to test patches and reboot to verify.

Thanks,
Aekkapob
