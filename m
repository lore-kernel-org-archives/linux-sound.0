Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028270;
	b=T3PB9Ci4w5ud2lE2clb9XDsTbhpAr6sTn+0APwECwzVFaeuNPTrHc0fswvHO8rnQg2KS
	 w/BtkgXU6a5MPZZ+oJjSJ3Z5FwmLE11tSgU0FN7pC15B93NEQaJmrIsdBIqvab4O3pFCM
	 PMYfuxJkPjUzvSqS+Q90Mo4Oy+EQa6FYzouQkWi54P76lWEwRsGYfdBQL206yHr52Cdpi
	 Ky+A2Q4OiE5GaSCeQfVqcnwcUn6svnYUXzVp9GmRdhvKrwbuu/p1htswITh1JtbOSTHZI
	 s6letNgVo5mC6ji67JqjBB2TpiDV/BhDgaKaXO9H+rngDzxcIMM84DTOEIa1z+9ZWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WMkXu52SGXsA53W3or1qQtJ/laJ7SV5NbGW//c/Nx/Q=;
	b=P0WGr/H2r5VoiDHvmeM9Jv8nJnlWn9X+jcMwhwEBqWSsAk04gCNepiwuHvLPOAm/DuTt
	 cGHIAFAl5nCL2zRjyV1j6GuAvUHYMakSWVoF5jJJgF2Z1VdKVKl0W2IiWYzQ7g2sXfNyh
	 4ElSgdCpPELreBnLpYB5E4UIrIqnykNtoIrAph+2PyyzSvCThkvUw3P/2rzGvexNI9DP4
	 Esq6/+76ErYzMpCLtfAKUKhmL6l2TGwScuXkVURqWpdIqxm0uu4w5/podyaAQVd+lqXB+
	 KJuthpNSGrV3xKwBYG/l/Izxhbf0Wixayz74hgjsGT7PnP+htnY4sAYkLvyF28vkGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LKTez2Y/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818B5606A31F;
	Wed, 23 Dec 2026 12:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LKTez2Y/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DC41F000D9;
	Wed, 23 Dec 2026 12:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798028270;
	bh=WMkXu52SGXsA53W3or1qQtJ/laJ7SV5NbGW//c/Nx/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LKTez2Y/K2kWRIywLJ7LV/DjatewWZaCrrgB+8hZNqDFT7lmnwB38dor2geC8KELK
	 3tIFBAK3hz//rOgWsNsjbtFPN9M3BFT07kbpofC6cefe4I+1JnqqWuacOU4UKo12wn
	 7iEXkIB0efz3xUsp9+FwlloNylHAWk0VMRS52ITQ=
Date: Wed, 23 Dec 2026 13:18:25 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Wencong Xu <xuwencong2003@foxmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>, linux-sound@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] ALSA: usb-audio: KASAN UAF / null-ptr-deref in
 usb_remove_ep_devs on unbind vs PCM teardown race
Message-ID: <2026122349-parole-rejoice-8e75@gregkh>
References: <tencent_751F019FAC9D28B51911574FB1D632210B0A@qq.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_751F019FAC9D28B51911574FB1D632210B0A@qq.com>

On Wed, Dec 23, 2026 at 08:15:40PM +0800, Wencong Xu wrote:
> Hi,
> 
> I hit a KASAN crash in snd-usb-audio on v6.18.55 and v6.18.68, and verified
> that the same logic is still present in current mainline (torvalds/linux
> master, sound/usb/card.c). It is a race between sysfs unbinding an
> AudioStreaming interface and closing an ALSA PCM substream, which ends up
> unregistering the same endpoint device (ep_dev) twice.

sysfs unbinding is a root-only thing, and if you do it and things break,
you get to keep the pieces :)

That being said, if you want to send a patch to fix things up for that,
please do so, but note that this is not a normally supported operation
at all.

thanks!

greg k-h
