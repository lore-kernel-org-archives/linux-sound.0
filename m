Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389573;
	b=Jt6/MF4PQjgk245lUss6jOtBPbuYpX0nTGMcDfAv1MChBVNxB3AWdwvJpuPTVBySHh5B
	 H17Zpt3Ktupify7f4p99e/rfrVI+TqvgpjZ2tcVX3KFPtt1Xt10I+LK0kpX0cXO7kYKhc
	 o4QpQCnZUnVG8k3QFF/tqzZAlW3u7B1bVw8RSVLR2uYurl9FHzvjUULRDpy7/hXfTWZR6
	 vLbvp4P00e2N406jVYT+1cVtvjo3KnELySwDENhgSi3y3ltLPhWuSSvXeTQT8SEnVnmZn
	 cCJZYpEglGI6RSc90LKtkcBV7d/h8PARtsReNLFB6M8nBQvnqIMSMA4CXGtfo5Av43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=fJLX3ijs2S1jPB/yjngtdVw4pqiys35EIZ0JgkrdLxY=;
	b=M2wF2xBVT5diGbY5yTia4e8TV6GtkqrTYGPGayN/DIV8h2MnbnBw7o/eNCflnCkZFRo2
	 HNNYwf2kuPA5uPwu9/o3ClCOzUlNZL/mRHu/JDwDzZkP9se7K9ooftYmbZkCDDwjp6U4S
	 VbBSvE4fJtVisczfKt50VA9uUNrAee3e5d56lv83g0Jt3Guq9wtK4eq6UDYh3YPIsnwcQ
	 2pEL16mSZ/tHwpS8nvqwz4AYC25gJr4eMkNSsRnt5SMQgsROo111/+M2WzsbsvowumlXM
	 H3yQlI8Zf4sFZq0/hj2nGbvbd9VnNmetb2nqyi8aq+CgGVHMQB4ZFzWxckJ49KTSAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ksj.org.uk;
	spf=none smtp.mailfrom=ksj.org.uk;
	dkim=pass header.d=ksj-org-uk.20260707.gappssmtp.com header.i=@ksj-org-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=riR3yPeU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC7F606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 13:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC7F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ksj.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ksj.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ksj-org-uk.20260707.gappssmtp.com header.i=@ksj-org-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=riR3yPeU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so5612765e9.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 05:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ksj-org-uk.20260707.gappssmtp.com; s=20260707; t=1796389571; x=1796994371; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fJLX3ijs2S1jPB/yjngtdVw4pqiys35EIZ0JgkrdLxY=;
        b=riR3yPeUqYtqXlnpwNRQXLfWREblX7dKID1rqHiQ0dGVgVd7G/DR9beJi7rfx+jDXa
         grDEoDH+F8FKstgnn7BttYbVxhlLRC8wjDHPCxfBPdD0jCAkGP4XJWzTlnWvRvfhWLn4
         eJnKH1IDhkPtlsUMIyPfmT+xeeeVV9KzzfdyXlzFs56VulwSevNklG/AV7WKiVyG2LDG
         inDKKJTxDngAx2nuMuYrXr34vTZ8EoMYF3cp6elOoLaGitbll0+blYfEjL8Jz6bAWWFU
         bBWKGA46Q9GkHDPkkCR0P+oduzpJJ7xfyI9bCFzF/XBXY1sWn5ASwMpdDXxQm0hrKiX0
         78Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389571; x=1796994371;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fJLX3ijs2S1jPB/yjngtdVw4pqiys35EIZ0JgkrdLxY=;
        b=DuvKiGqq58klRdGaOXsI69oUT2vttzlw8fl8A9OAbr1HXpQ83I2QEHnLYVXEnRmPVh
         mEeHo9QVau4YafajDrkDYwACYzPdO1JYy+KzRtLTptHr0u1FLYetKzKrQWfJYITHGBw8
         hqSP823pM65SYSh7HA7nj9ybG1oyOndoS/WiWD5052ydK+TLZSVABnzb/EKQeRn3STEp
         n8qc0tvT49Dxu4d2SlSYwcMlEp/+lpuzLDOdawJ9jIg37CbK9UfxLKbyjEebLfZQNdiL
         rin1gMZFE+yV1aokhnlNd2J8V2mFkCNqlXzbDVx/5veFTXYdeWvBCiPac6BZuysAVPnb
         NsCg==
X-Gm-Message-State: APuU4Z8Q04nBhsv7Z/ygb1949IAZpUOo0J5dAJymm7n34Fp/sv2avUEp
	zOeY4AXGl40kFagJHjVz9kFaGGV5N19LQOsG/yEEqpkekAU4lLfQBs60C3mamREcvg==
X-Gm-Gg: AZFdTZcTEycZewrozoS7qMm+ke+bpjpA1s5K11ZjKJOK9b/DNyffIGKe1GTiglGNdw6
	I/fZbajBlCvRKixuDCRyh07R5KvYId2ox4x7RmQ5c3/l/GiJlMF4BxE7/CWPFSS9svSlnHfFOn4
	zWE7nWZ6cZWaUcSpromUTj2Ja6T+LjmWlfuSUr2tUhlUMSE0w5mm5GAbbpJ94WarasFkK91M7Ze
	yFItZaUB/y3nUStwG1Hodp1O0c1aXdB+dKNhncFoPjmr4wtJnwFWnxEro8ykKGWgpLGLI9Da4rl
	3DkUFXMZCLd9QPiQm1kU2g7RWbtm6UigRft1kaIXvc7N6WnTvt5aNLFJUHrQEnULYwDYORpJ6Ap
	b28FMmRW79VQeJPlHZKavMnRQ5+R5S+4SShZjp+1f4TCngYc9mvqRAtzEME61dcJKbPKbFy/7Zn
	1C+9wrBR5y4lDeCcscFIC6lrt0a479vRrL0B1ijjviRAHMVqRUkixnv7y6mOAPekh1FCULVYHHH
	K6PAw4mLNOq90tkLnxkBLKsEXNNqcfqWqGqorlptsOZDujnirv5QboIpcl7hIVqUvxypDSk9/2N
	JDWS5Pbc0KWHBdV96SXfiXeE1pQOtE9vo6U=
X-Received: by 2002:a05:600c:c4a8:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbeb897287mr41295595e9.10.1796389570770;
        Fri, 04 Dec 2026 05:06:10 -0800 (PST)
Received: from smtpclient.apple ([88.97.110.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm156464135e9.10.2026.12.04.05.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:06:10 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: John Brady <john@ksj.org.uk>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [REGRESSION] ALSA: hda: crackle and "stream 7 dma error: 0x28" on Sunrise Point-LP (ThinkPa d X1 Yoga 3rd), 7.2 onwards
Date: Fri, 4 Dec 2026 13:05:59 +0000
Message-Id: <75B0133C-D933-4114-AAFF-A2FC3E8CAC14@ksj.org.uk>
References: <87mrqltpcf.wl-tiwai@suse.de>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <87mrqltpcf.wl-tiwai@suse.de>
To: Takashi Iwai <tiwai@suse.de>
X-Mailer: iPad Mail (24B156)

Hi Takashi,

I found the trigger, and it is not a kernel regression as I reported.

The crackle happens when the intel_pstate energy_performance_preference is
"performance" and stops immediately with "balance_performance". It also
reproduces on a 7.1.6 kernel (CachyOS), which I had wrongly listed as
good; CachyOS was set to balanced_performance by default so I hadn't
spotted it during initial testing. The same issue also appears on 6.18.49 wh=
en set to Performance.

Sorry for the noise.

#regzbot invalid: triggered by a CPU power preference, not a regression

Thanks,
John

> On 4 Dec 2026, at 08:36, Takashi Iwai <tiwai@suse.de> wrote:
>=20
> =EF=BB=BFOn Wed, 02 Dec 2026 23:28:41 +0100,
> John Brady wrote:
>>=20
>> Hi,
>>=20
>> Since the 7.2 series, speaker output on my ThinkPad X1 Yoga 3rd gen
>> crackles. On most affected kernels the log also floods with:
>>=20
>>  snd_hda_intel 0000:00:1f.3: stream 7 dma error: 0x28
>>  snd_hdac_bus_handle_stream_irq: 434 callbacks suppressed
>=20
> Those are just information, and you can ignore it.  They only show
> the existing issues that weren't informed beforehand, and don't lead
> to actual behavior change, so it's a red herring.
>=20
>> Hardware
>>  Machine:  LENOVO 20LES5P900, ThinkPad X1 Yoga 3rd
>>  BIOS:     N25ET72W (1.58), 10/07/2025 (also seen on 1.57)
>>  CPU:      Intel Core i7-8650U
>>  Audio:    Intel Sunrise Point-LP HD Audio [8086:9d71] (rev 21),
>>            subsystem [17aa:2259]
>>  Codec:    Realtek ALC285, vendor 0x10ec0285, subsystem 0x17aa2265
>>  Driver:   snd_hda_intel ("ALC285: picked fixup (pin match)")
>>=20
>> Kernels tested
>>  Bad:
>>    7.3.6-arch1-2 (Arch "linux"), not tainted: crackle + dma errors
>>    7.3.6 and 7.2.x (Omarchy distro builds): dma errors; crackle
>>    7.2.3 (Arch "linux"): crackle, but no dma errors logged
>>  Good (no crackle):
>>    7.1.6 (CachyOS live USB, a distro build)
>>    6.18.49 (Arch "linux-lts")
>>=20
>> I have not tested 7.2.0 or any vanilla build, and I have not bisected.
>>=20
>> Reproducing
>>  Play any audio through the internal speakers. On 7.3.6, playing a few
>>  seconds of digital silence with pw-play is enough to log the errors.
>>  It also happens with aplay direct to ALSA, so it does not appear to be
>>  specific to PipeWire.
>>=20
>> Tried on 7.2, no improvement
>>  - snd_hda_intel power_save=3D0
>>  - disabling runtime PM
>>  - snd_hda_intel position_fix=3D1
>>  - snd_hda_intel snoop=3D0
>>  - different sample formats and mixer levels
>=20
> Is snd-hda-intel driver used on your system, not SOF?  Then I guess
> that the problem is likely not directly related with HD-audio driver
> code but something else.
>=20
>> I can provide alsa-info output and a full dmesg, test patches, or try a
>> bisect if that would help.
>=20
> The only option would be the git-bisection, I'm afraid.
>=20
>=20
> thanks,
>=20
> Takashi
