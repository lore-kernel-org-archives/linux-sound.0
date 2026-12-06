Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796569751;
	b=2pwnWDZYqjIMapwoW6uyaBW1cBiwFbBodLAGPGbnSlSwRBdHaaGfWZdt5b5Y8qCvzEow
	 bOnRc5BDFlGVVo21mZRPEjyYsOtxZxBrpl0wEI3eYmz6r0D6n05pzcwU45/UfRyg8RKC+
	 SASjfYHFbVfxv6hAlcZMaLMXDsrJfKFS/DKKRF6ZUK0tD6EDLGYs6crWm0t1xvARFFxsc
	 PlaqCwmEJME0u3eX8LDfwrtp5yhPBrbcgQCNoAUt66hpZCdriMPSKYpNi7AsDYDtcMNJR
	 Am/TaqEIOnhiCkunFNnCoJaqrNLlp759NuONtJg+1guPXm3X/eH0E4zobYZOH7rcZ0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=heA2YmM989mdd1Np/cpFxDsth4B5uYQ1piuv0QJRfno=;
	b=gCyUUuqRh2P0qUpji6XBqJ3l6v53uB9jC1XVquRvhU78jTiwJ+c9QmaRnedfu9c10hov
	 SePoSa7x7hPCaT9U2Wc4NRiRMIf5bHPnp4OUtLPkydwp9FouwvQBzNSxgNpMFZ1awDeTj
	 FikSwhynoFTajx8w8arJ/h8xEDIUy4eCiKv4YXII0VYHUoN9mUZsic/JpPuCbGkJSFX41
	 ZME6RQhvByF+ll3Z4Tsp27WoRzZGA4+z6GwNOsy4EQVAWF0jrMhtJboVoCpp/oIRNu7DW
	 uBwCy6qOc+ppuSeV+XQI5RW0kczZHGpED2uM8h5Muqfx9gQ7l6LTXoBdGjuRxI6NsAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVphDFTR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9142F606A326
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 15:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9142F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVphDFTR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1475284f8f.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 07:09:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796569750; cv=none;
        d=google.com; s=arc-20260327;
        b=FKy9Ke9xwzCUe/5XzKats/r2X/x57sw/Yr+EDM0H+Z8DfWIZWhsnhi4F1zIse5Nv+Q
         FxN//bF1U3e/G84rXSFbvMU93hlh1oBHrL00zwxKberWVMV7UpuI3OodZmO1UYujAbe9
         l3QkIGwn3JvzHMrqJDkgHL51vhKYoONO3z64DFKRdlE/3GMemv40401O+GF4ZlMb6lAK
         6cERDl2NqZl2jFpKOZVlwltoZ4RzPvdg/+nRULUv2lTj5neTirrZ3mYR4kXbSTvZa3qe
         xpPBddAaX7ASCr7fzYIqWD3S1ENgx06/aqQXsdjTw5hNzQhgoVnNxu6aV09maaDCCO2r
         hffA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=heA2YmM989mdd1Np/cpFxDsth4B5uYQ1piuv0QJRfno=;
        fh=3lhGFukgol1b0Wov06mKWdh3Q/tq6pUiWwHGUzlJtW4=;
        b=rrcrpPM3PQDEjo9bfZ0c2MurzqF41v9NoeyxCBPQVi94jMRX//r6cH6eEwO0HdX+58
         qov8nOv9DgIh2zl2fF1Nci1bzfosU+ORAPpED+NbJ/B9b0YgcL2c0TsxEvn4WlpYyE7G
         zF507x/YyzPNkBnvMdhCyIs+Q+dUnWGxbwf3dxvwd64tiZZkPVPzRs+NTKz25d+zMFu1
         w/JWo7P8t0ix4ZGzLd8Vd6cKJgQ2nrDRoQYxR6LVGsUU3SsBHXmz2dHNA/bEfjOrJseE
         OdivGo6D6EguL8CrL93ivThbKmuHK2mejiP1PalKmKlfPTk47rapatgUqMtAzJJaFKHK
         lptg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569750; x=1797174550; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heA2YmM989mdd1Np/cpFxDsth4B5uYQ1piuv0QJRfno=;
        b=RVphDFTRCdF4bBbRjJqS6OAA8KoL18K0LBShSkPHwnSp5ONMgsK48X1v70UtMded8b
         3N9Qmt8NWBJaVV18J2z7IoOr717zHiDq+GGcSKsjHoY06K9RFaF3zWd/G9W7say7mkcR
         jQHuhQo/vMDq+Qi109C2zvZLnUbZsmVmDU7ZwsVSwzqJwR5OWVG2g20BzVEeYJEUNxG4
         hs0FnVf3N7kxORf3zyZoA63jF2N3Lq8Wj/bKE9OcUT/n3XiaJDoRyipuFEVhCBPgpdrK
         8z4WyKbh0DZDA9x8C5T4Es5aqnj5j1G5CYMRwonEHD34o5McXPtSNF3PYCHkvBGxEpKv
         UAdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569750; x=1797174550;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=heA2YmM989mdd1Np/cpFxDsth4B5uYQ1piuv0QJRfno=;
        b=xNyAgHbSSy5ABFtKEV5KwGGhXqTjnZAOqj7+Qg0eGk9wXugSZzacDTK1JFYMGxNdxV
         CR7joR8W3F7MiKVgXq3evUMTqBf3Vf0F4h733B0TTDhlrTqNdtWiV+ZeU8rsjGyLrTtA
         VmYPRE/+tlZfBUP/kbaizyym5mbPX6OUYDK2sQAKafGujG37fv54UxwinUFcZM75Qi9n
         JwVRXMeI4WJIARgLBCCuI7ToAcxRjXVtj5o7ZF32DcU0iuEOL3hlCUp0bkJlPoN1WB5X
         aQo8mP3U854jpH/ubYYFq4vAeqghrPwQsxcbpeoA+IZcZva1H8QF11Wq4gcECM71UMPS
         RWBQ==
X-Forwarded-Encrypted: i=1; AL+hErFZJCfOA9abKMJ8Ew3Tv4+nm4E1WVD0gcXzlSSwHwGZ2bArCYW8sn+PHLS3qaGaEYWRT8C3ZG74u1eieQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq2JYMrT5EyCx0H2htth0LkpFYMsSjCleNFHcY/Mq1IOEErwwp
	pZsB5uSQ0yyuFQZm9KVZjQcCCyBuM7WvHkBbEyrBV9KKo6x+MpYw6WHNzQf2zmBtSnBLAPhs777
	cTOqKLvtG0GclqvnvoFwnbmMgSMg/1r1cLZNj
X-Gm-Gg: AZFdTZeQ5xbgcANZea7jpb7SGMLYX/CR3smhZzoF4dVBp4BqQ/aJrIEy5I9/MLAVKdw
	7/F+YkUKtAQoWoY+WMnu2wVw/Cve/46IjRqxCnaJGISwFwr1i7ydYCGa9dH19qEYNgYllT0HXee
	fSP1QQcjFW/OfNEBaXekk7xpjIwJAcMqI3eUe6QjdNqz3fR2tpKU2oh++SsyqpRib7ShyfD9NxT
	TLdsjSQzR6aydbww9anJxRORBuWPzwok5566//xjyWOiG33SJgex89z0LlapQA6thiaPhKrD8Sx
	OGiGHSygaweZ/gi0M4F9Xessdc4aeZR7G87IiSTTw92nZqQHmloMMiTxLzawkSyjPwW/SqdkCJF
	wuJLTHM5k1UGwMoASF9FAuhXVItvjfHX4I5Y3
X-Received: by 2002:a05:6000:2c04:b0:4ad:2699:74ec with SMTP id
 ffacd0b85a97d-4d1e9c157bfmr15587122f8f.39.1796569749847; Sun, 06 Dec 2026
 07:09:09 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-firewire-avc-bounds-v5-0-90b1f7e5ac3d@gmail.com>
 <20261206-firewire-avc-bounds-v5-3-90b1f7e5ac3d@gmail.com> <20261206115256.GA166845@sakamocchi.jp>
In-Reply-To: <20261206115256.GA166845@sakamocchi.jp>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Sun, 6 Dec 2026 23:08:57 +0800
X-Gm-Features: Aa3M54rxD7ysUCp5wYp8qXAQjYqSset_Pcjb9uFs2mJYob5Rsu8dZMLdHvJ9038
Message-ID: <CAHPEe=FA9RbjpDjUbd61O=+yPBkhEt1ac-qn+EV=BjAMmC8v7w@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ALSA: oxfw: bound the stream format entries to the
 response length
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Clemens Ladisch <clemens@ladisch.de>, Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> > +   if (format[0] == 0x90 && format[1] == 0x40 &&
>
> Can you decide where this actually belongs? Either here or in
> snd_oxfw_stream_parse_format().

Thank you. I think the check for AM824 compound belongs in
check_and_parse_format(), in front of the length check, because the
length is only known for a response and not for a cached format. v6
will drop it from snd_oxfw_stream_parse_format().

Thanks,
Maoyi
