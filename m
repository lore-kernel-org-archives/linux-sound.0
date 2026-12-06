Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555288;
	b=pwDJnShKDgVeECGrbJyL3Dhp0Jp8TLbYNEc2ScWCQNmC+uf186HPtJiNxFBQspF9SqqS
	 f+4xpl+8HgAOH0DV6tamP9cz+H1CBxSWsW1K0jgm1VIKmMm6a+mE+fbJP3j8La54ITNKW
	 mCx/dSqmckmydzOy0VbHsKOS8xPF3UhrizwNR6FLB+Q9f9d7DvtCcHGqzeeJgIwDGUg9a
	 ANCyQpCMwbtLWn5M/4EcaGf/DfN3uaTGH/WY4QjyxTtzaSgtWYvMv0i8u/+9tUJRpJW2E
	 WDASdAKngWM85+dwgMGML4HjXx9oAJ9XC55ABvxign0BQ8KANOOmfIz+aUXak7xlFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555288;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=7s6EqwSNlFWkAhfUzyoAgebTbbmPg5J0j0eVgTKLO9M=;
	b=KiSL3g5tsNtfp2ayMVCxDRqKni3gtj+VFja7QApHc4cNuvNi0gM6KcqO2mHHR8iCTke7
	 aSSUfCXVUgGGG21WUJyXC5mwWh6wb3MrFOtusFS+z9AnSyHp4v3859NcPnVZ90Wojq1lv
	 WUsaXRb2QQ4/gqHH0/fz9u62CPKksSVD4W/CW95rtgu7i+owjGM7AkaxdOUrzoh9/niU8
	 lerXVhqoRxx/KY+za8mxvgBJgoKy2xaNi2LESDxKgVKSHOgcuThMp0UoXQk/wq5Sh4EMc
	 Zo752EiLWbmYsngFbaxI7q/VVzstg7Zwf/IrKufmolhkinKntuPQEICK9PpwrUYptBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NCVaHmmS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JNQzH9pR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NCVaHmmS;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JNQzH9pR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892CB606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 11:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892CB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NCVaHmmS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JNQzH9pR;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NCVaHmmS;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JNQzH9pR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9C645381B7;
	Sun,  6 Dec 2026 11:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555284; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7s6EqwSNlFWkAhfUzyoAgebTbbmPg5J0j0eVgTKLO9M=;
	b=NCVaHmmSuHlbb/DVn+RooEkV/ymFfTHEJTJo3gEj2SQ5udTmTFUtJtydXNmP62TFJIba9l
	Tz/4A26RjyObOotkoQiTS9766vasDwRhJQFnqmGJ6WQnQnrB+WLBUwYC8XFTqQ7NFPY3DZ
	KefEL3z0PkrxMF+rIieR/ccWnxB23CA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555284;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7s6EqwSNlFWkAhfUzyoAgebTbbmPg5J0j0eVgTKLO9M=;
	b=JNQzH9pRlbgADdyUYrOvx9cnp/OuuPiu0enq13wgvG9CSouxVkGC9CPm9Ef6B5iDxbtFpv
	55VdBEm753EjC3BA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=NCVaHmmS;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=JNQzH9pR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555284; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7s6EqwSNlFWkAhfUzyoAgebTbbmPg5J0j0eVgTKLO9M=;
	b=NCVaHmmSuHlbb/DVn+RooEkV/ymFfTHEJTJo3gEj2SQ5udTmTFUtJtydXNmP62TFJIba9l
	Tz/4A26RjyObOotkoQiTS9766vasDwRhJQFnqmGJ6WQnQnrB+WLBUwYC8XFTqQ7NFPY3DZ
	KefEL3z0PkrxMF+rIieR/ccWnxB23CA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555284;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7s6EqwSNlFWkAhfUzyoAgebTbbmPg5J0j0eVgTKLO9M=;
	b=JNQzH9pRlbgADdyUYrOvx9cnp/OuuPiu0enq13wgvG9CSouxVkGC9CPm9Ef6B5iDxbtFpv
	55VdBEm753EjC3BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5359B1352B;
	Sun,  6 Dec 2026 11:08:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id dx7CChRCFWvGfQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:08:04 +0000
Date: Sun, 06 Dec 2026 12:08:03 +0100
Message-ID: <87bj6ysm3w.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Salih Efe =?ISO-8859-1?Q?Erg=FCr?= <mail@salihefee.com.tr>
Cc: tiwai@suse.com,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Fix headset microphone on ASUS UM5606WA
In-Reply-To: <20261205184201.7530-1-mail@salihefee.com.tr>
References: <20261205160945.89431-1-mail@salihefee.com.tr>
	<20261205184201.7530-1-mail@salihefee.com.tr>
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
X-Rspamd-Queue-Id: 9C645381B7
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Spam-Score: -12.51

On Sat, 05 Dec 2026 19:41:02 +0100,
Salih Efe Ergür wrote:
> 
> The ASUS Zenbook S 16 UM5606WA (1043:1df3) uses an ALC294 codec, but
> its existing fixup only handles speaker routing. The headset microphone
> does not work with the default configuration. Retasking the microphone
> pin alone exposes an input but produces only static.
> 
> Configure pin 0x19 as a headset microphone and enable the existing full
> headset-mode handling. Chain the existing bass speaker fixup to preserve
> speaker routing, and restrict the new fixup to the UM5606WA subsystem ID.
> 
> Apply only the pin configuration before probing. Reusing
> alc2xx_fixup_headset_mic() would also rewrite COEF 0x45 and restart jack
> detection during initialization. Avoid those extra operations, which
> can conflict with the cached state used by the full headset-mode helper
> on runtime resume.
> 
> Signed-off-by: Salih Efe Ergür <mail@salihefee.com.tr>

Applied to for-next branch.  Thanks.


Takashi
