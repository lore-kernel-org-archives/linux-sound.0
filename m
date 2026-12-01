Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796111675;
	b=t6scf+WW1yFbPVcagefVGP3QWayqdJrChoHDZ9fFC2qzeI6r7os/SYuz3wtyfJXMOvIr
	 0FSnzkxz1zRr1sI5cUgQbWjmbmtCJbV6SYHiuH34tfzBo8EVFW+iM99V922VXbvadxpXm
	 3hFL80Ibs5KyfcN8sjBuXVpDdhdeaqextnJeML3G+0uC7b53sbUJNWEa7zaR44+XUpUou
	 pq3GV1C/0nKJfJyLmCEVWSNz6F7D2GwGDqMJxYfq8IK0vP7Z7phMairp2CSR303mRyi4P
	 dP0RcG7uq+GlqYDwy2vdJbyXt6l5phuAvfAwcGoREIXg0qEOrOQB2jZzBxK2J0G3osg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8xEAdNfleIbi8ofRylAagRtiCKIIMlZMBo5HgEzO6rI=;
	b=wRbxzr9+iIDr12AeyJfDm/iAiW2yHtfYQRpkQNy5cehs/36fFqp4bZKSKV2Sr2ufBHV2
	 jBJV6AhKbpfkuW6WR82YFNKIDW3Ft47VkGqs2gYmj203uBbTodv6FJ1lFMJyapLcJY31y
	 SAbSBvNbMxRTyyLQYeuthS8gzmlajy/+KQ7wgNIiv7j34FCg+dIsZZ5ASL/Km9K94NJEN
	 7xyacYRjDrT3wC2ZoRKYzGrTJM/ZZZ7vMAXVOromqlw9dq2ElkFSX6gXfth0ctUgVQb6f
	 tzZ2jz/dHpQz7fXi+PGRA2cnDrl9jZaMTL4ypw4bss1tq5Pg9h4rd4Rl2pZtkLea+aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg1UVwW3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A87606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 07:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg1UVwW3
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so98220091fa.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 23:54:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796111673; cv=none;
        d=google.com; s=arc-20260327;
        b=lk345W2wMd0lD7oj0OvCwh2KuLRPQRZ8NLCOVwW39LQ10yf5wZCV+FG0e+c7A8RtPS
         fs+1MZHc2WDQ4uR9TtpCRKWtLeR82HtDuAfas21PWrgL5bN+8+jn5RkpskEOwkwy59m0
         RlrsSJ97klQCpx4bfUQCprQEaEhiujsIgzzyo4pc2DqHSbv+OxLOJrPeAHi2y4QM9otP
         Twr2J4OpSihUtpjXl5l7LSKHY9V+5+aYD0JzLS9Es601tdi4+SfEjdP/g08dpzYkBQaG
         6iZ5FwY6GSdxSbY381DWh36bjv37dIEI+QQBmUwwoZx1WdDrUsxA15x7qZKg7Qzb+KlK
         2sGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8xEAdNfleIbi8ofRylAagRtiCKIIMlZMBo5HgEzO6rI=;
        fh=8nKGS0NCB+29SMDSu1mji1QOOrGkt4P84qQi26p3vIE=;
        b=V5fYyaK6gQSpX2vmnHTuLgcXkdAhU8O0ABcCul/4uorCFzKmiW+jTKp//fX1MF1Ac0
         6eU4yCAXO6VjiXn1i0wflu7s1zlqDO0PRQSydfdcDp9moebgEsUE4g9Rp29L7tv0YGeg
         CH3XbLAUAH7hPABOE8fSxx0De5wrzlgGEovRdTLzZOqO3wti79oxIf9rkSZLo1qeN5Nb
         LEKb001v4dMizSykC2bPfXmxXmkj/O3OzSCnoWohs9HzjKLqrXSSK7VMC8KkkzOM1MgA
         V4DFDINdfNo60azthyaoz5DL8e0VzT/jRD+dwUzBC5aMeuo7jLZ2EZ7EZJbP8F8auJp5
         NV5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111673; x=1796716473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8xEAdNfleIbi8ofRylAagRtiCKIIMlZMBo5HgEzO6rI=;
        b=Cg1UVwW3n4+G8Z60h3dAVJUYK0knCmcJ9OC6G72yA/o8+He4aU5IboTYdnmMR9RG/5
         IRKNqGWqL03wWUHmCdtrWYsSOKS3aPwgO+JKciobVIPT9twXnCtEOJBcI3+F7Gy0ftex
         K8BYbKzxqKT8tAUdLUrXvp50FQDEWAI/91xCaitZHkKRLshFpuRczdz2IIporwoSQPHP
         Sv6e60SNPzx71tMQ5itjmleYfnNEzatrHxY5Sx1kK/SPojOVmR8jSgTmmkaEeC7yTTZq
         f0R+eSHUScCeoNod4iITheTUubzkXX7uDZU2WRG4aVvPiT0DIywGQn3gYY15HdwTptVn
         IpjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111673; x=1796716473;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xEAdNfleIbi8ofRylAagRtiCKIIMlZMBo5HgEzO6rI=;
        b=09dUJzqS2hlQXtSHlGf6eP6JA/Pm+2hRD/uU0SiRx5l5iNxwCWd5QMyr5Wslx2UvjP
         SR4qQO6sEYaj+DZTyknI+6Q58zU2a5aHbPnpdOPf5EK7vssiRsAhsJd9bJo1x4hcssGE
         A2zm9TLVzAoDkTlZ3Dnx2n/NPXZUFClrBTfGsV0YYEiTFyI4bLqRyH1lH1LHiL8g3c2z
         dBny9rID3fKWEIctMq5Ef4u68Zp1FMxJWrV5KqM61BAIWyoNXVeB/kHJdqNNRQtFzPX+
         3HclWFZEZJt3EPidXAUqllxgTDJdUbJcm3CNsesHRBV/lzIlQBVtTPhlD00D+UV345dW
         3huw==
X-Forwarded-Encrypted: i=1; AL+hErH9RPToNhJAuY+aHQmMt5/aiYr4BOOIwaxWoEv42vPzuD3Uuum8V3H6uzCUblnY0qIsxmd7LfEct8FTbg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OVGRc8iAJCkBJ2CnQAZacCzV2tSmOnyeejNKjBTxPyvJWccSc
	olyX/lf+lXcGj83g651y/RPzN9UcM9VbXwm7W5uUKxVnuWuiiWgNVRXmpnadHO3bCL8A3C0f43Q
	MfdQS+UaQjZ+E+4rugegP1p+yklC+c40Ss8OKFw0=
X-Gm-Gg: AZFdTZdGkY1Z2Bf5zX3fO4pzsrGSJOteW3IHEyAMT1TFoMDFwwy1Odiw/jQ1KQx9MQu
	eW/lmanFvhHe1guHNN5z2CaemzBhOz8Zh7/16RNvTR2yUfsfIBD4F9nsTk7IfCzyQUHwcKWkLAn
	581xH8S+dPYDIdo2w8ESgXeDY7pGbLlW+bxHAqG39yIfwY6553BZughXVm4EdsCUYDtlHTNfXXA
	OcUvDPooxaKajxX7xukGZMCvp8wkS0x4nXGvvoivu1/6ij6h6LgDDcbbpN37jw8qsS2VeTzrSh+
	zjFggRbg9UkSgJ9U31q1dIcPTrlNE6fXKoKJrx5j6xfuWt2E4RhlZDM7XEb1VDamtjBlfq1NVVl
	807laPyF+BEF6awbbXPTidz2vdeF/j4Su93io
X-Received: by 2002:a05:651c:54f:b0:3a9:9a2e:27fd with SMTP id
 38308e7fff4ca-3ae7f7cfce8mr123449811fa.0.1796111672978; Mon, 30 Nov 2026
 23:54:32 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260911094539.237430-1-antoniodilorenzonap@gmail.com>
 <179007765990.322763.17356606026712759937.b4-review@b4> <CANcofmUeSPtVsCdsQ7Lv+pSw9Y5BovAZWVNC3rKoXD-7q0Y+Sw@mail.gmail.com>
 <SJ2PR11MB8424BD6AC815533B4889C5D6FF462@SJ2PR11MB8424.namprd11.prod.outlook.com>
In-Reply-To: <SJ2PR11MB8424BD6AC815533B4889C5D6FF462@SJ2PR11MB8424.namprd11.prod.outlook.com>
From: Antonio Di lorenzo <antoniodilorenzonap@gmail.com>
Date: Tue, 1 Dec 2026 08:54:21 +0100
X-Gm-Features: Aa3M54pgXElXf-rJyoZm_reNW_Hx2k94KadX2fC1n2E-Rg7cVkEPvhwUhVsTlvE
Message-ID: <CANcofmVxkyRRPbwZdXNdhSGJJbkn1BBjtGDrTygHWYsLrhNatg@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: Intel: soc-acpi: add SoundWire config for ASUS P5405CAA
To: "Liao, Bard" <bard.liao@intel.com>
Cc: "broonie@kernel.org" <broonie@kernel.org>, "Rojewski, Cezary" <cezary.rojewski@intel.com>, 
	Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for explaining why the static entry works with the incorrect
DisCo value, and for reviewing the patch.

I haven't tested #5986 on the P5405CAA yet. The results I posted were
from testing the SmartAmp fallback in #5904.

Would you prefer a v3 that documents the DisCo issue and explains
why the static entry works, or is v2 fine as it stands?

Thanks,
Antonio

On Sun, Nov 22, 2026 at 1:47=E2=80=AFPM Liao, Bard <bard.liao@intel.com> wr=
ote:
>
>
>
> > -----Original Message-----
> > From: Antonio Di lorenzo <antoniodilorenzonap@gmail.com>
> > Sent: Friday, November 20, 2026 11:59 PM
> > To: broonie@kernel.org
> > Cc: Rojewski, Cezary <cezary.rojewski@intel.com>; Liam Girdwood
> > <liam.r.girdwood@linux.intel.com>; Peter Ujfalusi
> > <peter.ujfalusi@linux.intel.com>; Bard Liao <yung-chuan.liao@linux.inte=
l.com>;
> > Kai Vehmanen <kai.vehmanen@linux.intel.com>; Pierre-Louis Bossart <pier=
re-
> > louis.bossart@linux.dev>; linux-sound@vger.kernel.org
> > Subject: Re: [PATCH v2] ASoC: Intel: soc-acpi: add SoundWire config for=
 ASUS
> > P5405CAA
> >
> > Hi Mark,
> >
> > Sorry for replying off-list. I'm resending the test results here
> > with linux-sound and the original recipients in Cc.
> >
> > > What's the issue you see without your change?
> >
> > On my ASUS ExpertBook P5405CAA running Fedora 7.3.4-200.fc44.x86_64,
> > the stock kernel selects the generic SoundWire machine driver.
> > Both TAS2783 amps log "function type only supported as DisCo constant".
> > SOF does not load the speaker topology, and ALSA exposes no Speaker PCM=
.
>
> The 'function type only supported as DisCo constant' issue is caused by
> an incorrect DisCo table value. Which should ideally be fixed in the BIOS=
.
> This patch works because asoc_sdw_parse_sdw_endpoints() assumes
> the endpoint is present when there is only one endpoint on the device
> (such as the TAS2783). https://github.com/thesofproject/linux/pull/5986
> should also resolve the issue in your case.
> I am fine with this patch since it won't impact other audio configuration=
s,
> especially considering that not all OEMs will provide a BIOS update for
> this issue. @Niranjan FYI. It would be better if we could add all impacte=
d
> configurations to snd_soc_acpi_intel_ptl_sdw_machines[].
>
> >
> > I retested the same Fedora kernel with only the SmartAmp function type
> > fallback from thesofproject/linux PR #5904 applied to snd_soc_sdca.
> > Both amps were recognized, SOF loaded sof-sdca-1amp-id2.tplg, and the
> > Speaker PCM appeared. Both amps then logged "init writes failed, err=3D=
-5"
> > and the driver rejected playback. During the same boot, the kernel
> > reported a divide error in sdw_compute_group_params() during PCM prepar=
e.
> >
> > Stereo playback and the internal microphone work on my local
> > 7.3.0 build. That build uses an older kernel base
> > and includes both the static match entry and my separate TAS2783
> > stereo fix. A comparison on the same kernel base would be needed to
> > isolate the effect of the static entry.
> >
> > Would you prefer a separate report with the logs for the TAS2783 init
> > failures and the SoundWire oops?
> >
> > Thanks,
> > Antonio
> >
> >
> > On Tue, Sep 22, 2026 at 1:47=E2=80=AFPM <broonie@kernel.org> wrote:
> > >
> > > > +     {
> > > > +             .link_mask =3D BIT(1) | BIT(3),
> > > > +             .links =3D ptl_tas2783_l1_rt721_l3,
> > > > +             .drv_name =3D "sof_sdw",
> > > > +             /* "dummy" tells SOF to require function topologies w=
ithout fallback.
> > */
> > > > +             .sof_tplg_filename =3D "sof-ptl-dummy.tplg",
> > >
> > > This looks a lot like the default that hda_sdw_machine_select() has,
> > > 754b3dade5dd ("ASoC: Intel: soc-acpi-intel-ptl-match: drop rt721 rela=
ted
> > > match tables") removed a bunch of board specific stuff explicitly.
> > > What's the issue you see without your change?
> > >
> > > --
> > > Mark Brown <broonie@kernel.org>
>
