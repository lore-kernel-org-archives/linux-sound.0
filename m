Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151101;
	b=K9q43VyLy68CDx36x3wp/xkSZmqkU0ZZjaPTqdXlc+0Kr3rGOylSmr+wFj4dzvXglkOm
	 r0gJbIZ1Zr+ghGeTx6THXJVhzOIxGXa4F5imn7vnuWsAxZZMlgqSc8GcMUEAY0bFWu68f
	 960ZIg7kKRSBIb8k45gpZJeM8RKO5XPXyNYZnaI4r6P+IWIXfBNwurky2FVN/Ih/A3QJu
	 2G+/viLun5PSUoQUYNEXgCVZp6yHTBR23QefGngOfmRphQ+/ldHJ25yQrKJpCOrc7YPbA
	 EgPyhTzDCpNbIJyFT52WDbHNUOHy8PwhA0oT9FF4AdJF4c90kEc384Mjm7wL/6GSprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
	b=mxL73Jbllbmggt4bcP4ksQG8ONlFWCEhlVmPt6pXpVO5456YuGBEaHrr2V6dhA8hdywS
	 229+55opWlyJfqCMA+bAQY2NM56Jq4gBmYAcGDHJUfZvSxuHg/2w/n/h7ACeaftbb0G2s
	 KLd6nh8WhRGYj3/umBaDa5JOb8yfit9oABt7tQ48HzpmTwvdw9apM5bdsDvZIp2hJgBWj
	 YizPqGAYJ2Xk3Gtzr++zLX7bXX1ewU0Sb+8G0RWGJzGUOhdjVsLMUL0Ouj5gtcV6zlXWo
	 dSFv6Y0VRCsnx3DDjDvxLxJpDGrKgYpy31dTf+vVFg2llXUEWjlHdT8bez8VCpnX6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c31yUEIv;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A9D606A330
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 18:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A9D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c31yUEIv
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0481b35c9so71736095ad.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 10:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151100; x=1796755900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
        b=c31yUEIvNXodstE0lqw5h95N2M7/s7uV8o9t/X/rYbCD2QGYWGANiEzPtmvuLKTmFF
         WeeTcXdvb9Xadm4fvnmnHz+Jbat/pGdxWP5qbiuQb6YBhXBBVau/YnY6X/gxFukeLWMZ
         7RbobseZslBL1zHwhVtT21S+Qvjs4CVkRgICGLBN33+x3k5VDBqIPA4+/F7svRFY0Ms/
         exX5Z2aMmk/hzroC5Jyhc/N9PWuliS4TnZwE98Ek5ynLBgrCMPmYU4W9waSUNE626YE5
         d+610eMwnbM39GRQEOAicXMhrbLrrD7QolY+ECgMZp9zIs48r71y0MWDVUOpNbmYLC6T
         jfgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151100; x=1796755900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
        b=sG2hlMSzLmhHTPVxHtmcuT2jWxNHE0+uxIoB7ObGX2UiqIdczj7XNn5noHrAMtZEy5
         73TZTUMeSV9Mw5ivrb3g4P7CqhXUgw1uJHfr3ltuCeD3mRNY4Vl7xpnfmQcto8DwgIAp
         vklNEKcvCxqzt7+H1NmP6OoW7BzSw03ckAfHuC0hazVyu3Xf3lAeOuCgkjH03qVXRnCZ
         OWl6jeU8yod14RT7pf/EOFqz8ITnmwqJ74wCJsTIFrFgFDULKX3wkCv6OCELzxlR6Z0K
         OcTjZ4WfxWofoiicZZjY3dmqlF3aYS955hrsSCWOpE5xDgrA3sWyyQipQbFNKABjfF4g
         DRqw==
X-Forwarded-Encrypted: i=1; AL+hErFFTqcn6958OHgyOuztzYhTWwJqBXc1E6UVLGfmQm9Q/gGMs0zduiPbffjHVlz+TQMhJwcta/+3DNgW2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2O/7dD1peGf4aZgElmRrDLxRKrLy0xsmBOvHhKr8HauR0s+dS
	9XpTaca4APpauJxUaANVa/67fqjj4XoPz4NepwS/JAKJgY2t8+ZNMTshuCXHSQ==
X-Gm-Gg: AZFdTZcpwZDZdf8iTqP8DjIlmj0keLTmN0XjHYtzPCQCQ/DZz6fNFVW5FEA4rlG2/PW
	0kfH0JlIH2BrFn9pAcZ4oTh9GQ/CQrvnnzwi7v9w8lhtQo+b+YZTu0dbeJehyeRnfIq6bC6h1cU
	xgGp8A2Jo8oEvKwcOs+x7cwHXVVj5LEPJz10xeRaYDrKRbBDdILjUU2sF4hd2rjV1DtpzHNUmrm
	6rUzgZq9FUpTmfyacAjiIr6bKKtnBgaJJXY/eXZ0abF/VqTynG+Ly2W71068bPewkMDBJWJuCct
	uMyns6ymyv1Sx8R7v1JjGsCDOmXMXQNgaqfkzzzJVHau4v2PRdzULvwcSMG2kiHK3x8UrkuC18Y
	ItND5p9LWUQ+GD9GDA4iZpmpTaGq4e8Rvqn8dnThKrl3BvPeTDnw47IXleAYiUxV8an8JUoTOoz
	uH8QJHMAEIr9D5vHrfE7K/wmcscCouNHFcOmpzn3bnU+8HePLkE6N82tiGs8IPsbz+VVSiTZZ/3
	cAwIUZrk9fiYL/Vr0eQ3R3O9okdo0QQLnewsO+pDtV+WjypIM5e5vNGSibmqFv6JwyX2qHdVEga
	zCjPCQcF1KREWeBfko5tq7TEWgYkbcXNtNheqA==
X-Received: by 2002:a17:903:1c9:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f114345b77mr150313525ad.70.1796151099646;
        Tue, 01 Dec 2026 10:51:39 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm185558515ad.59.2026.12.01.10.51.37
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 10:51:39 -0800 (PST)
Date: Tue, 1 Dec 2026 19:51:39 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Flavio Giacchetti <flv.giacchetti@gmail.com>
Cc: tiwai@suse.de, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org,
 regressions@lists.linux.dev, regressions@leemhuis.info, oneukum@suse.com,
 perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
Message-ID: <20261201195139.2f68b98f.michal.pecio@gmail.com>
In-Reply-To: <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
	<20261201133002.3ca8e13a.michal.pecio@gmail.com>
	<87fqwhyx2x.wl-tiwai@suse.de>
	<CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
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

On Tue, 1 Dec 2026 18:13:50 +0100, Flavio Giacchetti wrote:
> Hi Takashi, Michal, Thorsten,
> 
> I ran the upstream tests I promised, using the physical X3 in QEMU USB
> passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
> 7.4-rc5 in the guest. The host was still running Fedora 7.3.6.
> 
> The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
> but presented configuration descriptors with two different total
> lengths. With the 1245-byte descriptor, all three guest kernels
> registered the card without quirks. With the 893-byte descriptor,
> enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
> during the ALSA probe. I did not capture a descriptor-matched 893-byte
> run on 7.3.4 in this tracing series.

Could you post 'lsusb -v' for each configuration descriptor?
Do you see these different descriptors on the host?

Would you still see different descriptors on he host or guest, if the
host is running a known good kernel like Fedora 7.3.3?

What happens if you run the good kernel in the VM with the whole xHCI
controller passed through, not one device?

This could possibly be a bug in the host's USB stack, though I have no
idea how any USB commit from v7.3.3..v7.3.4 could cause it.

> The host's "Event dma ... not part of TD" warning appeared later,
> when the device disconnected again under a new USB address.

That *is* a bug in the host's USB stack, but it shouldn't be a v7.3.4
regression - more likely it's related to known v7.3 problems. Though
please post whatever logs you have showing this.

Regards,
Michal
