Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372705;
	b=OnVLX004B+n5iXxjLeCh+Smics76E56g+zZKAZ1VRNAARLDersl9yzdtIVBC7XaWo2dN
	 IbDcvsvAFcsAu/hP5o9vp6/ZCsnLnmEtAGjctFiZsDQoF0TCXm1WzeC9tUbosE8lvA6iD
	 PBUiS8GdI6o4XdkV2Rh/6Nd+96YiOlpRjmxBMC94uq3GueW/IQNvNu1G45wa0qrkaMlaa
	 MnniRExkQIieRHEq6gLmSuycxqrVyQCnU6+REVvFPJO3T4Lp2+L+9Z2stZJS2omKwfooZ
	 yx2L7A+jz4r87a5i+kAsj+jFSdo4a2X8y8X6VViVQRais2rQ82FzdmqD3c/CTZ+lxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372705;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=fb7zimNlfe7+rKc/iaqohw70UA/B13n5aFf+tXPM4uE=;
	b=xjXyrJowWDdOAaXoLGooUMa9lQLhwRwFsHVAgPvvHAGqRkTeKLsSM4qy4u2m0WIgc+uB
	 dflq/lnx88pX5ypLO/6sVdEfuVlIhSjM0FvWFTU5trXUDmugu9vb5FRzY9x/8ZjC/73i9
	 mYcPakLpj47zSwXWoEdjSJ/GfGG9BxSNJq5nOmr4xBLZ+UY0y7VMPda9rWwlWds2HRHF5
	 2mrlu9bZ1rZN/OYBH+KOsrRxg7pi02z6oVHEb8hWijZa+7P97xo3RvhJdOXUocwup0Hrq
	 k+uUjJoVgwhnWrBdccGo+VP8pwuZh4jq2XgXLUVrOCEHYoBhUlxdO57O6YCvpA4IMuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="0dvHiIK/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="oXHTr5M/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="0dvHiIK/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="oXHTr5M/";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272F1606A335;
	Fri,  4 Dec 2026 08:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272F1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0dvHiIK/;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oXHTr5M/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0dvHiIK/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oXHTr5M/
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 67ECA208D3;
	Fri,  4 Dec 2026 08:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796372703; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fb7zimNlfe7+rKc/iaqohw70UA/B13n5aFf+tXPM4uE=;
	b=0dvHiIK/v8azU+1IHbpAHVXUV/MxycnywzxRI6561NxZ1+ydVKTy2bceYulXyKEC5bShIB
	7GRjdQVd0xixeFi2ZtblQS3IC8RluXIO8bzKTuj5TbX1i3dwA2ozFIt64dvbBK9PV4Imtg
	v/g+eatFxRo00uF68rhwXh4oFaMlB0o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796372703;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fb7zimNlfe7+rKc/iaqohw70UA/B13n5aFf+tXPM4uE=;
	b=oXHTr5M//OaooS/O5mF32pASacBEatn51bZAPeOKHFDRA04bsBoG3fPaeKrHj+98wj1ya1
	fLL8dcY1izujmNCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796372703; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fb7zimNlfe7+rKc/iaqohw70UA/B13n5aFf+tXPM4uE=;
	b=0dvHiIK/v8azU+1IHbpAHVXUV/MxycnywzxRI6561NxZ1+ydVKTy2bceYulXyKEC5bShIB
	7GRjdQVd0xixeFi2ZtblQS3IC8RluXIO8bzKTuj5TbX1i3dwA2ozFIt64dvbBK9PV4Imtg
	v/g+eatFxRo00uF68rhwXh4oFaMlB0o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796372703;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fb7zimNlfe7+rKc/iaqohw70UA/B13n5aFf+tXPM4uE=;
	b=oXHTr5M//OaooS/O5mF32pASacBEatn51bZAPeOKHFDRA04bsBoG3fPaeKrHj+98wj1ya1
	fLL8dcY1izujmNCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 127361342D;
	Fri,  4 Dec 2026 08:25:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gEUeN954EmtUUgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 08:25:03 +0000
Date: Fri, 04 Dec 2026 09:25:02 +0100
Message-ID: <87o6b1tpup.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: tiwai@suse.de,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz
Subject: Re: [PATCH 0/3] ALSA: hda: Separate codec read status from response
In-Reply-To: <20261203183149.5620-1-sreekuttan2156239@gmail.com>
References: <87zeumtgjw.wl-tiwai@suse.de>
	<20261203183149.5620-1-sreekuttan2156239@gmail.com>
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
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,kernel.org,gmail.com,vger.kernel.org,perex.cz];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Thu, 03 Dec 2026 19:31:49 +0100,
Sreeraj S Kurup wrote:
> 
> Hi Takashi,
> 
> I reviewed your comments and the issues found by Sashiko AI. The review pointed 
> out that "0xffffffff" cannot be a valid command with the current command encoding. 
> It also found some missed callers and error-handling issues in my changes.
> 
> After reviewing these points, I think the proposed API change is not needed. 
> I'll drop this patchset instead of sending a new version.

Admittedly the current API pattern isn't optimal, and your suggested
function would be better.  But the API conversion is a cumbersome task
when used widely, and this doesn't bring so much benefit as you've
noticed, so you traced the route showing why we've stayed as lazy
animals until now :)


thanks,

Takashi
