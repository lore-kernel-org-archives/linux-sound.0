Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151393;
	b=Cn5emwa1YSdXsFZLmGxj1YcbZhBWUEp/dQJzASFJaQQULXSvzIPeL7XacBlDnqpqCsWe
	 egTjBW3caMRuW+7CZwwyv1RUv+ayKJCdFRhU/0mdsLa0T205aDIyKyLJCxXIa7kGJrN62
	 kOlbbQaZ4PdA+p0E6NrpQJMYG3ltNO+UvgpVf2UBVYhcpC6OUHFHc+Oay/DpPE6L1+unf
	 n7NgJMKTuJtj7ZNAn+t/5X6ePKtGIkC5PsxtMVvjGykXLBYr+nSG/T78YyjpFWQuyy2eI
	 AeQr9ntUo9UO0hYBMtT0mRxdU3MXPMTrJU77j+b+8DfLv4vuwd/05IlUPmSaQo31kiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151393;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Nx4wx0y6jcWUtA2EzHxIeji/PUp3z2KTKzTPXEBzvEw=;
	b=esfrlanMB/jbIPa3gA5638dtFuBlkFmzlalHzmmqOBg/ALy4t/64h5REm/NPOgc38ECq
	 JbRMp6icxm47tURcoqQCV/zeyk4LOIPIFscmZzvsYHh8UFLuuH3C4ugrUuj6ie3FCtEYV
	 9HkJJBXfcWUhv41r5neTQnJpNbFLsHoe77GPQHxPnvXKTqEW+OpamXjyuzpkvRuWWvmM7
	 635MoBgCtsnyGnYUv9qqNtnrgJ144ADi+3Uq1gT4gz9Cl+M2NoSjgl6lJjjgUwGqyfLUG
	 rKp6weGeYXU986kwCANV6a8oF4w8nM8PSN1WIpMZNqgILrsN9sIphzHzFEfkMei7DNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NDqShVhf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M0tu0Xpt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b67j270Q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1boKDrKG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D56A606A331
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 08:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D56A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NDqShVhf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=M0tu0Xpt;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b67j270Q;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1boKDrKG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EA13122504;
	Sun, 13 Dec 2026 08:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797151390; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx4wx0y6jcWUtA2EzHxIeji/PUp3z2KTKzTPXEBzvEw=;
	b=NDqShVhf7H7ZmPzgsQUmJnbzpwdQDXCvbTtAfTSGM8WECMbozb0WJO1NWANLKuNxyY1sy2
	T7LsTjqfS9i4WbRCxR3JxbGLUnW46A+cU0SrD3q51yECu1e4YTv43h2aHCXn7Z3u8h9+nR
	YhpaWCZ6KtqI3q7bORGkOVRI6h3Q3ec=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797151390;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx4wx0y6jcWUtA2EzHxIeji/PUp3z2KTKzTPXEBzvEw=;
	b=M0tu0XptCL/cW9B54FCLESOPzcE0EkRWYuLu0Ci+ZZwGGm23Ey0GRyS6wGFK1zA49vFKZF
	+odALMFKJjUFrzCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797151389; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx4wx0y6jcWUtA2EzHxIeji/PUp3z2KTKzTPXEBzvEw=;
	b=b67j270Q1sl32et0/WQp178O7IeIgMwj2tlA1YwK0EySOZZ2D/6F0yuWVRc3/JVwGP3+tz
	Ee2ST4NSBg0TgUIe9c16SkxDR9EiS7HGupxMgUT9XlxQM/zn45GXvQkxI7dHT0e4gYPFMT
	M8oz4t7IHizvQinMrxCD4kA2yrXNJPY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797151389;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx4wx0y6jcWUtA2EzHxIeji/PUp3z2KTKzTPXEBzvEw=;
	b=1boKDrKGERDW8/mk/nUlX87tu1hnijbkx9K7qodQ4H6Rg7/mwvEOMZS43O7Db3qM0lFtHi
	fjmUo1mrnEafOKDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 906B113326;
	Sun, 13 Dec 2026 08:43:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id JgndGZ1aHmvpYwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 13 Dec 2026 08:43:09 +0000
Date: Sun, 13 Dec 2026 09:43:09 +0100
Message-ID: <87y09tvaea.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Avishek Sen <x0rzavi@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Kailang Yang <kailang@realtek.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx
In-Reply-To: <20261212190157.14579-1-x0rzavi@gmail.com>
References: <20261212190157.14579-1-x0rzavi@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5]
X-Spam-Level: 

On Sat, 12 Dec 2026 20:01:57 +0100,
Avishek Sen wrote:
> 
> The mute LED on HP Laptop 15s-gr0xxx (SSID 103c:87d1, ALC236 codec)
> does not work. It is driven by bit 0 of COEF 0x07, like on other HP
> 15s models, so apply ALC236_FIXUP_HP_MUTE_LED_COEFBIT2.
> 
> Confirmed on an HP 15s-gr0009au by toggling the COEF bit with
> hda-verb, then tested with the quirk applied on the same machine.
> 
> Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
> Cc: stable@vger.kernel.org

Applied now.  Thanks.


Takashi
