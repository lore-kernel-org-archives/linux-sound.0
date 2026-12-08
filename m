Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718956;
	b=5n4ij8Cynu7jpD/Odh2sTZs227F93cfulNzfodN+PdZRtc44lPKQ46MLfqBbrSn5cCc2
	 Qei/h2aGyNZ6J/AnHDcNEpPMQ3EIz2+zZsMUOfJ3PznIN6ItXNh9rj3HoCGDFxeS+h0qP
	 6dYrpFPbXxHNLGOEk+k1PiKEkicoQQnPWtxccn0CEDqjoIFGhDEUgpGeq8z2lX6owIw1g
	 Mm4glMRTDR4frRiRbRdZyZnv0HQGZw+5fxggycJdgZ+lgwiphxh/oz7aAgslIB6Ef5uXt
	 UQXZ/4oNqwnJVt+j0Z7kEdvzUfP4btAdY2EbtmCdgBshobt3yBi+0+c5aUhBdeXjBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718956;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=jdajG4b8R8Vuq6sgtOR26xf5JeRWtNKQasJYkIfK97w=;
	b=YSeEYpD/guYbJff90XzYJqJpXDBXx974+YLU1DmdYtV2yfwi4kz0I1/CL9sWzDe4mDtP
	 X6xLHAc7VaUhnQ6Q+t+kSYob1TUYvJyEcx9ce30LmL8gDkBBB14rtYKz+I2GF3I/rE66f
	 GvF5W892l66aKdPtcG9qPKhae19e1b5cUpkeUB4NxrsGzA8CqNlzaBE9atleQ+umIHSTN
	 MSw3iwm/bmS/QV7porXCKS+TlyrNtFH5f5C1CcvV3LK5nERtPkesb3/sGvpigFRXMvhi8
	 UA4y/sDmhwCEey9NMDlrQQweb2KaCety4m3JzGfRgxpYHR7aafZSdlDpaRHoHZ8rhZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TEk2+nwM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GWTa4tDM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QKWbYIK6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ww0rZ9HA;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20CB606A69A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20CB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TEk2+nwM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GWTa4tDM;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QKWbYIK6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ww0rZ9HA
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DA14E336D5;
	Tue,  8 Dec 2026 08:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796718951; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jdajG4b8R8Vuq6sgtOR26xf5JeRWtNKQasJYkIfK97w=;
	b=TEk2+nwMOD36IfLwCHpPSpbRLtpZAYMtUdgQa0nAeg751tdcvthDorUcjhi0AMoIArF1Be
	qaUjXNDItsRurHUKV15DbaMcZiNs25nDgAQFL4FExjFaGV6xCIXVSONCl3lnPpNqHDZnp6
	FuqBOej2YLDbqqdiDlALuRDLx7sUpLU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796718951;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jdajG4b8R8Vuq6sgtOR26xf5JeRWtNKQasJYkIfK97w=;
	b=GWTa4tDMdw4mNCkELa/DTsThvMSTSfQifG/vsmun6LD6E5nmOCvRR3jpFsbIWTwI13iw4M
	cyWrDVh5FoMKCUAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796718949; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jdajG4b8R8Vuq6sgtOR26xf5JeRWtNKQasJYkIfK97w=;
	b=QKWbYIK6Yu8z50xE0nJwowTAJiWwkbstq+5X2olH+0oJbii7/MEuO2u/OSK074kTSd9BU0
	VtV7K0Yjpjby/CPy66RekUpSCPxZs2qCtNUMugUhsoQIkJrfcrMXt2A5ywjG+Opu7noDjE
	Ydc6LnULHxrp9aSYF52BiuEBCLkU+Pg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796718949;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jdajG4b8R8Vuq6sgtOR26xf5JeRWtNKQasJYkIfK97w=;
	b=ww0rZ9HAepz5A9HsWM4DjcFt5FZl+mCh0STFGBHtHROe/ZbzJtY3CbzOyR8vgGsziS+uEH
	BJmf42SgGUVP68Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 911F5134C6;
	Tue,  8 Dec 2026 08:35:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ToD2GWXBF2twLAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:35:49 +0000
Date: Tue, 08 Dec 2026 09:35:49 +0100
Message-ID: <87ik14p3tm.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: maoyixie.tju@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: qcom: Check all 16 bits of the card number
In-Reply-To: <20261207-qc-offload-card-num-v1-1-3bb12cfb21d8@gmail.com>
References: <20261207-qc-offload-card-num-v1-1-3bb12cfb21d8@gmail.com>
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
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80

On Mon, 07 Dec 2026 10:26:30 +0100,
Maoyi Xie via B4 Relay wrote:
> 
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> handle_uaudio_stream_req() stores the card field of usb_token in the u8
> pcm_card_num and checks only that copy against SNDRV_CARDS.
> prepare_qmi_response() indexes uadev[] with all 16 bits of the field. A
> card field of 256 or more whose low byte names an offload card passes
> the check and indexes uadev[] past its end. An unprivileged local
> process can send such a request over AF_QIPCRTR.
> 
> Make pcm_card_num a u16, so that the check covers all 16 bits.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness with AddressSanitizer and UBSan.
> Not tested on hardware.
> 
> Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
