Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122326;
	b=cIHzFT3f9j6q508ILqFTJ//C7DdkQ3KIcDu0yeL+MGNihF2Oeg+V/KYFcQUeqvhcwnSg
	 kzNXj8LsHS69CZ/6X7tsb6QM3Uk+ILwQh3//G5cU1+012aV7GNqCbKTKGYPyNOGrWbJmX
	 jiaktzCxT89bTIN3DMOCIKUy+Vv1ifFhzXrVGaBht9UVy+m6OHTjJjpQtf63u1kH50Hv5
	 tolOwQlnPHKppj9BmdrXo00wD7GQyGQKhp66o4OLl3BKZrxYGnIj/r5UaD0EETSRe12sW
	 PLVn1mCo8dvgAjMh/JNSfSere7ngn+VChJ3qWjUYbGdRgQSB+RUDpOVP77jkz6ISWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=yo4/FtwI6FCP7+LJW7dtsD3QRgMYJ8EIBe90X5oA7ZA=;
	b=lR+BFe5IuW6NMhDGJJnjyhANyrVOQ2jzjnIAhdzD1zJQ5XXS+ANP5mzoL+e+KRVu0VUN
	 KatWoxnoM/h2t/G5MSR6XGugwyZsWHhEIfRjFAwt2C7CTEGZlwiwB7HMBKvKB5YSylxZv
	 YRvd0cUMNPrXGVZZb0MFgdm/ArTmqAUtGZKypFYhiL8DG4GwVCxofPl5GvdEtM0UIwe46
	 RfyF3kw6W+KnAXTb+f/44lOKCKnxsWGhAfK1uvsLnPG8wgRQhmf9IA/JBvv8LB7/t8O4T
	 IFjUSY/XdVXXbhGnIdkJDdQPuimZjakFqqFHWykkG5rEvtK/8jYK9P45uHuf2PD2cng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b="AsUjQ/ig";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60971606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60971606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=AsUjQ/ig
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so8362087f8f.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796122325; x=1796727125; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yo4/FtwI6FCP7+LJW7dtsD3QRgMYJ8EIBe90X5oA7ZA=;
        b=AsUjQ/ig8Qsa2ZeANpd7zRw9riHRwui2af++Zx4ET73lkvQFPz+Lnh6pJpwQu0REM0
         dMs5pP32Oj3mssUe+y4GlM7KZxxT5bTULBN6oEgMq1QrfURArHqSHMtYkMsFDHGy9xxz
         823GCtDLmNydFlqky8wslGyRLJlmUUWt3nsxE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122325; x=1796727125;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yo4/FtwI6FCP7+LJW7dtsD3QRgMYJ8EIBe90X5oA7ZA=;
        b=vtfpIIEU9qKiHzGOz3EmSAeDwztmtHQ40cD107y6f4h8tU28GD3ZbtTsA7NRdGnL7L
         zyUtf5hDONSOAmtGOeG6GHfXRQLXzIOpQVncNscJqFoLtRCdSeSOD9K9wl8uJ7/08Rzv
         3l1CmSUX8jgZ7z46XmlECG+98b41vErNd1qlNTOz1GYbsxFh59agE73X8xb2Q5jHZLjC
         7/jCGOEN143Td8A3AEZBgODFY8H8XByAcnVdog+tdxTQCKkt2IMbp3jBbWlvD/Pve1w0
         QrdGZEV7cE3cyeCw9WgThqLfGDP0Y9VERvuJt5d3/D0p3PhZlU+4JVgnyXVydGk6DRtM
         9HQQ==
X-Forwarded-Encrypted: i=1; AL+hErERolhD6yYyI8xkIoy97fhgVs3DPfOd1CDNrizuo9uOeQBkrhW2VzaM/6wtFBXKGmIL5txYXdTN34o9LQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AFfGNPZrnMdJk97Opel7tEBLivGIjyU7bIdNetlSg6IiE0mhd
	BpsP/ZaxMtamBvVdSb1X/YpxLFj5jK3CXH4Cr5XqtFm011cUusY+y1gf0lxn9prnHG68DC2pLm4
	bqnr/vw+yn8auIurxUDZrdUt//31n5njZV1NcqTx0bfVGXV/Qe5eNH7rv4Q==
X-Gm-Gg: AZFdTZf5w3hA5+E0/QCZnlLmjrW9BFNdJeoU/zAmqupQBZc6vPn1xhmJHaznWYHAvp9
	I0IqUPozi4Dlh4W6I6047dvnggXLdXV7Vbbhu8F4YCJFR04XFgVa61Z3sHkBaKof4enqZ9zjFdc
	x/AR7lW0r5JJbq8PFs6XCazS0RY5eweXLR82cPcfuX/JgmKUag3QPAVsrDSUYV85VdcnGfYsgxy
	wCKv9G6p0qRfYnaSn/7irjHCU4JFrKBnBPrAVuvFBWoTOTJJ7k/btm98NbsbOqS4j3JL2rlJYpI
	veAHT0e7s6ve/wAY6Nco1hq3V95Izu4uNXhO80Dz5e3Pszml5i5VuCrgJqjymR5KrRF62L+iXkh
	0TLoF1bpLl0csJqRBpSBRPskNbLscphthDnWmLEEKsjdJHNGVy3BwhMcssyK3vEpgiI6yWK/VBS
	hEWNKzU7AzghLAeZJRHQu2jhmZVpb7kHG9+VRN2rEWB9oGcDfOvnUyfdKH9SVgGZI+5jPRVn7ye
	9OU1PG0qvxDPby76dZ/PQ5EYYizvq+1uIDZtF2WdfJZ2pGkk7Sw2giHH6Hu+1ds2/bG9SV73DAT
	6DPPTyxTmCYGLReb1cPbBsfbkzcAWGEv4q0YWuEdHgps12n/e1C8qsvzdO9p8Q==
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr70817815f8f.29.1796122324872;
        Tue, 01 Dec 2026 02:52:04 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm80377311f8f.14.2026.12.01.02.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:52:04 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5
Date: Tue,  1 Dec 2026 11:52:02 +0100
Message-ID: <20261201105202.143108-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

Hi Srinivas,

On Thu, Nov 26, 2026 at 11:57:37AM +0000, Srinivas Kandagatla wrote:
> Both the V4 and V5 multichannel PCM media formats carry the sample word size

I see Mark has already applied both patches, so just a test report for
the record.

Tested on the Arduino UNO Q (QRB2210), on next-20261127 with our DP
audio patches on top. ADSP firmware ADSP.VT.5.4.1.c4-00013-KAMORTA
(Debian firmware-qcom-dsp 0~20261019).

The ADSP reports ASM API version 2, so this board takes the V5 path for
both playback and capture, on every frontend and format (bps/word size
16/16, 24/24, 32/32), with no DSP errors. The 8-entry channel map in the
V5 structs works fine on this firmware.

DP playback (MultiMedia4 -> SEC_MI2S_RX -> ANX7625), checked on the I2S
lines with a logic analyser (32-bit slots, BCLK 3.072 MHz, WS 48 kHz):

  format     left marker   right marker  bit walk
  S16_LE     0x40010000    0x20020000    15 bits, slot 30..16
  S24_3LE    0x40000100    0x20000200    23 bits, slot 30..8
  S32_LE     0x40000001    0x20000002    31 bits, slot 30..0
  S24_3LE,   0xbfffff00    0xdffffe00    sign in bit 31
  negated

All bit-exact, and S16/S24/S32 have the same loudness on a DP monitor
(before, S24 played about 48 dB too quiet). Headphones (codec DMA) play
S16_LE, S24_3LE and S32_LE without plug conversion, at the same level.

Headset mic capture (MultiMedia3 <- TX_CODEC_DMA_TX_3): S16_LE and
S24_3LE are now within 2 dB of each other with the same speech and sound
clean; before, S24 capture crackled. The low 8 bits of S24_3LE are
always zero here, but that is expected: the codec DMA backend runs at
S16_LE, so the DSP only pads.

PipeWire, without our S16 workaround, now opens DP and headphones at
S32_LE and the headset at S24_3LE, and all sound right.

Also fine: 20 open/close cycles in a row, 44.1 kHz S24_3LE resampled to
the 48 kHz backend, and DP plus headphones running at the same time.

Tested-by: Riccardo Mereu <r.mereu@arduino.cc>

Two nits, if you touch this code again:

> + * uses V4, which the QDSP6 firmware has supported since its introduction. (The
> + * old V2 format, which lacks the word size, is no longer used for playback.)

Capture moved to V4/V5 too (__q6asm_open_read() and
q6asm_enc_cfg_blk_pcm_format_support()), so "no longer used" without
"for playback" would be more accurate.

After this patch ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V2 and
struct asm_multi_channel_pcm_enc_cfg_v2 have no users left in q6asm.c.

Unrelated to this series, but found while testing: since commit
55207a5b6959 ("soundwire: qcom: add multi-master support") every boot
on this board hits the WARN_ON_ONCE() in qcom_swrm_port_target(), on the
first prepare of the codec DMA path. qcom_swrm_compute_params() leaves
port_params zeroed for ports whose qcom,ports-word-length is 0xff
(agatti.dtsi has several), and qcom_swrm_port_params() then writes
0xffffffff to DPn_BLOCK_CTRL_1(offset, 0). The write itself is old, the
WARN only made it visible. I've sent a small fix that skips those
ports: "soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word
length".

https://lore.kernel.org/r/20261201104714.142340-1-r.mereu.kernel@arduino.cc

Thanks,
Riccardo

-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
