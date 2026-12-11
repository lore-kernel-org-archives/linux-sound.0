Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009044;
	b=J0p3etUc4Tvty1zeL0G3lDZSCcpANUXUBLX9UkQlX9Z06tdmKKhzgog2DZno3SWpDDxs
	 boUuuYE+Y1rEcq8NQ0vIrnqrLSe6Hzgaoix3/k8fKduMwBGlzTuHNxaNZdVmKDBTIjFHJ
	 y9Ll3X91Q0etqGDP6I2/d8ea9OoghI1hNWtW8BXJl153tyR5QF5myz4PYDncEJ21jwi8g
	 +GG2N1+f8vDdSNKYro11jiXGekdmdBcUPLh9v2lPBzXbzgmI3bhWrcNyMV2UF0I7L9nMy
	 VHfxw6Ln0+vNnQmUvkhD7nT0POLmxcd3g4+wjlAFchRPxh0HeYC1zcoESLOA2OZITZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009044;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=C1M2D1MTfjekEzjIBvYRVB1tI4Rz4AVXFdSds2oWl1k=;
	b=tf2+9RxLtxWFZ4DRaK8JKiUyFhJeLcClJ/4pN3c889WSjmGdMO1lQmgY55/htX966eY6
	 1R91rnR3jTx3oWOPIGl3HWidUwbrOZmpBBm6P4jz3yrQCdIGNchmoaHLiMmZa3yUzL7pH
	 EfYUU5WQIOwsVLzHGjpYgMPq+Kc0ajzKt5pSSRPbARpIdDWErwUqXaA0G+sPJB13FDGbk
	 PS3tiV+TAq9pmAoe2WreoMrSdRE0DGc1vPkEH6ViCBmzc2e+2R0GYF50XwtpBf5nb2cIu
	 wGfzWDQkydEsvUwr3sIFJrye5iqS4r1bYkDh74cZ2jHxIiPTtmb+Wo649xNBb+/kT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Yf6mnd8K;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e7uhXNzu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="EmEsHVQ/";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=y60jdXyP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828FB606A31A;
	Fri, 11 Dec 2026 17:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Yf6mnd8K;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e7uhXNzu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=EmEsHVQ/;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=y60jdXyP
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C984921BE1;
	Fri, 11 Dec 2026 17:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797009035; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C1M2D1MTfjekEzjIBvYRVB1tI4Rz4AVXFdSds2oWl1k=;
	b=Yf6mnd8KGsW/x8gm2DI1Lpwx4MEUe/DYRgFY8PydZ/FQpvv56UX4MhHF1yBVjS3DcvTqjC
	zKYtju7o8uhWYuKG9smhPBPA/o1qhLAGiMooevIWigVkoRZHpUxrbNmaCs2EeziNqTqyfC
	aRTh0naE6yf0vZPWu661918rhh6aTA0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797009035;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C1M2D1MTfjekEzjIBvYRVB1tI4Rz4AVXFdSds2oWl1k=;
	b=e7uhXNzufoSOwrmgsa0RID2w4VxZX/J0qtEJeay+6f7kTrbKg8KKliTR4EGPrFI9QCG389
	ho62k0cUwxxQ+xDQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="EmEsHVQ/";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=y60jdXyP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797009034; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C1M2D1MTfjekEzjIBvYRVB1tI4Rz4AVXFdSds2oWl1k=;
	b=EmEsHVQ/7w79/RKfPb+QEzBbgYPHepGn8lXfnAabtcTuWW8jZ7oMwoFohzP3ZWMzsURE7s
	qsrnYs1bPN7VFYAf5/+Rbx6YssvbmDzCn1bXuB9oSX9KTEe1zQtH6Bu29D+2Jdeq2I6z2C
	o1piI4BVOBmnyMNDTxpvWJn5elk9440=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797009034;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C1M2D1MTfjekEzjIBvYRVB1tI4Rz4AVXFdSds2oWl1k=;
	b=y60jdXyPbK1tVPzy5kd9ZwinG2ugVrvZDclSKNL0r0b2vOugy8+tR7dCJ+f/WpI7xMTsC8
	a9gHLGaOEAsqDKDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 47FE713316;
	Fri, 11 Dec 2026 17:10:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 365lBYouHGv7YwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 17:10:34 +0000
Date: Fri, 11 Dec 2026 18:10:33 +0100
Message-ID: <87a4mbyc8m.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Gagniuc <alexandru.gagniuc@hp.com>
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	sashal@kernel.org,
	gregkh@linuxfoundation.org,
	zhangheng@kylinos.cn,
	wse@tuxedocomputers.com,
	qin.wan@hp.com,
	damien.dagorn29@gmail.com,
	sean@starlabs.systems,
	kailang@realtek.com,
	dnaim@cachyos.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a
In-Reply-To: <20261210234623.708-1-alexandru.gagniuc@hp.com>
References: <20261210234623.708-1-alexandru.gagniuc@hp.com>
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
X-Spamd-Result: default: False [-11.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[14];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,vger.kernel.org,kernel.org,linuxfoundation.org,kylinos.cn,tuxedocomputers.com,hp.com,gmail.com,starlabs.systems,realtek.com,cachyos.org];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C984921BE1
X-Spam-Flag: NO

On Fri, 11 Dec 2026 00:46:23 +0100,
Gagniuc wrote:
> 
> From: James Fu <james.fu@hp.com>
> 
> The HP EliteBook 6 G2a laptops use several subsystem IDs, all of which
> require the ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF.
> 
> ID's 0x8f14 and 0x8f19 are also used on the SODIMM variants, while
> 103c:8f9a and 103c:8f9b are used on the LPDDR5 variants.
> 
> Add the missing IDs.
> 
> CC: stable@vger.kernel.org
> Signed-off-by: James Fu <james.fu@hp.com>
> Signed-off-by: Qin Wan <qin.wan@hp.com>
> Signed-off-by: Alexandru Gagniuc <alexandru.gagniuc@hp.com>

Applied now.  Thanks.


Takashi
