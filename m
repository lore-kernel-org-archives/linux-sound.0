Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128201;
	b=zuYCSddWKIdGE11ubB+UcHKsNdpFRuPaGNNQkn0deFiU0RQX+cFvlOFElNKzioZ8znDI
	 MSBBLtlj3wOAZtNNyNClkLvIQuoTfcjs7n5EXV/plxH6loesssJoZO89Do8t0AzYvia00
	 nt8WvyEymZyNtkD+6DWHRawDk8xGI9/8T4pJ+6ZXJ0YO1aNuphM0Mj93KVFic5QlFVOCU
	 DzzPjyvYUVlqrHCRBO820OFAlpyoltOyBM4CzQkTScNf37a4D0C9mZdXCyIIKrTQMlDYK
	 hdZFvyGJZ+JAerF8jgxErus+i8jhu37fEIwla0LRg/yHVRgZg6571cCuOR7xdJJuvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
	b=3DJGAddV9Y1BmgEQRT0qPEXprQ0WgsSffbe70lIfbg+HNU3BzX2HN58hFeN64vBCvZBl
	 fURkan/iFJQ1d8vW/7eVNvooui9lVM6KmB0E+Ub4rwDO6cEqSU2z05zS2wNC+pSj1j+HD
	 KhQrb2a9eP7hb3PFaKhKuDDvZQAdIAoOiY3W4D0SZAwRD4DSo62HUFvI75C2dSz3k6xoA
	 iHqLZGouZnhttrkXT5C9eot2EauK1YyZgBvEoYE7PcPQ+leaV82qe0mvl1FW8S3CrStjy
	 bmiAInSpdEa6ef1d3ENvfbAIsrNv2TPJ/ylcNKYMBZ9Gv3dFhqfikLrDRkSeq4er/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXceeFlc;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8E3606A32D
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXceeFlc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so99264245e9.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128200; x=1796733000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
        b=CXceeFlcRztkofW5pbsUc1Hg9tLWWQWkThqW+pkoE1QTcgpKjQAIJ8MRANDRC+zDbX
         Dz7ijHKPJ9hU+nQENkZfYipvHJjY0X+idKjvUJLYDo/KS07o36LFbU2fdZwRFhSjYrhL
         p6po1dBu1HX/UL6qc7utn7chK+PYX7L6RCo2Offt49c8Sf60CfggGgeEgWXhXSclXze8
         YD9EtbihxPOBwJiJU+/eX5Z8M3TweMoZ/FIFLESBbWDdkEk8H6vXIYhGL9zJR+MARDZ9
         8d3iC2x2C7Ss2S6hkFgs4K2rWk5OSohJ4DWsXTZyIZ5qXjAVbqKVFMTSyMewETtr6w9A
         cf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128200; x=1796733000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
        b=Zhy2fSth3/mJWTfhFs/Cgb+SwDKWLNmxoKjC46hTT0ESHMrqaa502apVME7q55e1T6
         cOWSVFlXf9U4VZ4mo0w5TxNsdeyhanBWyDjbp+iudFLHjxkVAIeNEO05QqGKzvbzKtOF
         +TkW6i0a30yHCrTQvxnqQe9ZWMkRcjlkrqL4sYzOLh4bdiQuEivu6Rz9k91+rq2z7LBQ
         5DWQ3Fi7nP0sVrO3YIISQ571Qsjc/YWJb0x8GDrNVHzdXd/2/gxQNYOvMRDfnlMr2HHg
         VKsk+MOoUb0JUsejCHo4Rzxk2RioajM/n0XRBiFqZx8a+I6XYMFlFgcOaLTvxMYM05/i
         LY5g==
X-Forwarded-Encrypted: i=1; AL+hErGCzARTjUjwfVYuLeC8+ZBiM4VTBAfIlk1VxXugJ1UiqtrbH5WVagI0z2kCeBxq5GN8LDxnPKeNEY9TQw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HlIS8gTyKlKG7/VVokvO4GprRoXkjn15/YwnieuMchOCeXHEo
	a+otmIFhIh4dTW7NugNVp3v/+rNRuN0hx6mG2GUjgi5VwX7IJJcG++iK
X-Gm-Gg: AZFdTZcyIoAIb0Qzr5RpwzPaGnxScHem1ZMqbeXJqqNt1rt8NEsB1oBMAha67EzEPAJ
	/6Hc6iWx0CwWrIPH417c7pHSX9Uvi9mxWKt5B3S+Ria06+uvXqH8wLnms46lCeRO/LkFfK0d+29
	9RXkbxszibhABdVwUwh48/YGqgNehvFu7t1RNSHZXll3YLVPnTiDY9KZEazYmKsd8OwmDrLKiay
	zQ2YVE1ndTqf6DlR4ZeOe2Lc38FVluBZCx0m99Gt28Mr78CGCWsQdYy0ycJOrYGhKY6bsCUPAWM
	aZjQJbyj+y0CuP5xBZzfNZ005GAWB7r9yhRoOxaqUDbV6C+hWh20SDxqpbPlK30uicBkIw8EPBN
	kkfU2B0cO0QlPTTz+d8zYy7m7AsWb346s5QnjFnrbu5jT5yahIUH4uAXT9I+FgCykn14tP7o9WO
	bhdU51MMkstXPyp5yrOevuPfjJhHFSpsWv6htgCgiD8RD2zdaL6Z8pRnPb7JYcsgsrxN65fTVQc
	YBusOBKOnKIneTnQoKqM1od0WYW5qki1U1uk8Ngt9fBs19z3dzoia/mjiNzW6uaalPRrKrWidiy
	k9MOA7aWjKF87JZ7O4dhAdd2pDDNnoFx/1fB6g==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr804562595e9.22.1796128199899;
        Tue, 01 Dec 2026 04:29:59 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1850679845e9.4.2026.12.01.04.29.58
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 04:29:59 -0800 (PST)
Date: Tue, 1 Dec 2026 13:30:02 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Flavio Giacchetti <flv.giacchetti@gmail.com>, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org, regressions@lists.linux.dev,
 regressions@leemhuis.info, oneukum@suse.com, tiwai@suse.com, perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
Message-ID: <20261201133002.3ca8e13a.michal.pecio@gmail.com>
In-Reply-To: <87mrqpz4bu.wl-tiwai@suse.de>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> On Sat, 28 Nov 2026 13:37:17 +0100,
> Flavio Giacchetti wrote:
> > 
> > Hi Michal,
> > 
> > I checked the historical kernel logs for both questions. The same X3
> > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > interface 1 on these Fedora kernels:
> > 
> >   7.2.15-200.fc44: 4 boots
> >   7.3.3-200.fc44: 10 boots
> >   7.3.3-300.fc45: 6 boots
> > 
> > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > high-speed comparison. I have not yet reproduced the failure on an
> > upstream build or identified the first bad commit.
> > 
> > In the meantime, would you and the ALSA maintainers consider a quirk in
> > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > 
> >   options snd_usb_audio
> > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;  
> 
> If that improves the situation, then why not.

Because it was apparently never necessary, until an unknown and most
likely unrelated change caused some problems nobody understands.
Unless 22247f502468 is somehow responsible, this bug is practically
guranteed not to be a your problem:

git log --oneline v7.3.3..v7.3.4 sound/usb/
2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200

Regards,
Michal
