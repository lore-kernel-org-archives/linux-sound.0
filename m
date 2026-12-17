Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496774;
	b=3vBVxOtniulWdgSEKtvQeXQuBdHmm0Z05s3bOdlPf01fp1409lxwJIYUDh/ort4i4KC0
	 Bzl4Dd2Df2HhRt/9bMXVpfQtfmGSoqnnK/WPXLLZshn2eklmb2gm3MAiNKTIoSJN+De3p
	 KkvgbV+WiFZjtWN3Tlu6VA18zbCMhosYeIbNTrQS3mCUhZfjm0DjmZa3oxgae7gpRRcuc
	 hcVSa2jdp6zIsn2IuRkUf6sFNBEL4FFn30hhorL9wqbdv5Lh2I0VcCjgH1ZbbzHSxQA5I
	 ef0TOTl95jamGs061q+Z9VVTXhfsbDDMW7ngsiIt0941i8Q5FD/PuTXO0NYdoYq9PFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496774;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=Yl4ARtBb7i9W91rkuXE3D8yqtXRhhQP+Lex8xzlEN70=;
	b=SucmOUVkvBohslI8v3G+BZse+j3uoyymX7yEprKgdF7cz+yyRr7FeXxplJJ3LSUmYjpB
	 uGC9IAHT/p60lVXm88a6lyHS0XFWfdMc0qpzwwMOvzfGrdvDFubpd4gxA8azuvQ5KqTKe
	 Jvj6yFqdEdCWvLCIbJVQmfqPbN9UrfmdVnCcLp/68RW0a67R9nBNMh+ZLCOVaDIakTjB1
	 zDJ8omCml03uBNsAJz82vzgFi0MOHitWqqA50Ie0qazzxz5Ie+TNW6Im3C+sdPG3eE+i4
	 uadcL1/0F/oRBHX2w2DDo0/I2UULcfU7UJnrW65TN+74UR6NKoSLhGaePof5MppH1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S1KE34OO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hi6HbYYH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S1KE34OO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hi6HbYYH;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9685606A692
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 08:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9685606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S1KE34OO;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hi6HbYYH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S1KE34OO;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hi6HbYYH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DA7FE22030;
	Thu, 17 Dec 2026 08:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797496762; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Yl4ARtBb7i9W91rkuXE3D8yqtXRhhQP+Lex8xzlEN70=;
	b=S1KE34OO3h6Pl2liZXFY5mPj/envWQoknwHt47pIYdpk7g66lPsbn7CsNIfjxZGOE36gO8
	7k7zdWkobQyv+XEStCz/50+mXpBSd1/BDghTUvGlqievYOzwOyibtsTR6UJj+HvVWMRErz
	Nyjl0FqJkFborPsG3tJLVZ64Wnk8Mu4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797496762;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Yl4ARtBb7i9W91rkuXE3D8yqtXRhhQP+Lex8xzlEN70=;
	b=Hi6HbYYHu2GD2YDxaDSkH/JMGU4bPYQ7OgAw80Pi1rC88PYzf1OA4fqD26JPZ3JVJWQHdu
	2TnL4Zxj8yMPt1AQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797496762; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Yl4ARtBb7i9W91rkuXE3D8yqtXRhhQP+Lex8xzlEN70=;
	b=S1KE34OO3h6Pl2liZXFY5mPj/envWQoknwHt47pIYdpk7g66lPsbn7CsNIfjxZGOE36gO8
	7k7zdWkobQyv+XEStCz/50+mXpBSd1/BDghTUvGlqievYOzwOyibtsTR6UJj+HvVWMRErz
	Nyjl0FqJkFborPsG3tJLVZ64Wnk8Mu4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797496762;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Yl4ARtBb7i9W91rkuXE3D8yqtXRhhQP+Lex8xzlEN70=;
	b=Hi6HbYYHu2GD2YDxaDSkH/JMGU4bPYQ7OgAw80Pi1rC88PYzf1OA4fqD26JPZ3JVJWQHdu
	2TnL4Zxj8yMPt1AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 770D613408;
	Thu, 17 Dec 2026 08:39:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id aISdF7qfI2sqKQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 17 Dec 2026 08:39:22 +0000
Date: Thu, 17 Dec 2026 09:39:22 +0100
Message-ID: <87qzfgz4g5.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: peterix@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add skip_iface_setup quirk for Steinberg UR44
In-Reply-To: <20261217-ur44-skip-iface-setup-v1-1-a7c71b9972c8@gmail.com>
References: <20261217-ur44-skip-iface-setup-v1-1-a7c71b9972c8@gmail.com>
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Thu, 17 Dec 2026 03:35:27 +0100,
Petr Mrázek via B4 Relay wrote:
> 
> From: Petr Mrázek <peterix@gmail.com>
> 
> During probe, __snd_usb_parse_audio_interface() initializes
> altsetting 3 at 192 kHz. The UR44 firmware disables and resets
> DSP effects whenever the sample rate exceeds 96 kHz.
> 
> Adding QUIRK_FLAG_SKIP_IFACE_SETUP avoids the probe-time
> 192 kHz switch and preserves DSP effects, while playback
> and capture initialize normally at stream-open time.
> 
> The device is only affected in its non-CC mode (0499:150e)
> In CC-mode (0499:1704), the issue is not there.
> 
> Signed-off-by: Petr Mrázek <peterix@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
