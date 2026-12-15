Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331580;
	b=Dkw+BQHIQq2K99JSS43J2aHCzmkNgcrjkyNC/cKhqxaFO8PnJmJG0k/E6/CRRxWqOdNk
	 9j4lrRvTr+oFbsGBTv2PYr65sLqGm1BNmT+H9y8r3I6WDi1AuaO0GnqdP73uJK6P13/1C
	 pVIdKaEwfjyEelCypu313r0JbVQwltFlrCyDrvzEDzp0QPi3YTiL/QISmJEb5AjIXXC+z
	 /eRRejpdj7yPd+l/psGRHM48RDr5iEkEbIcOewq8eASXSJ4UtxHfxXAiZwaHbjHI4eGLL
	 DQTqq4BCmq//t47A4D9iOGPYf5v1LebNfgZHMYcXnB/L4M5lhgVRlNu5Z63pi8DmeRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331580;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=MLX3LTnIjmcbUIfDtBDj/9BiZuwnbbJ1R+rYa6AeVwU=;
	b=Mk0ttka8VJcMA1ta2USxmbDx1NUXRiQ7fTGXDaJeFcjt8r0GnXNhF0xEJfpsiMqURjob
	 sWMIu0xn7YnW0IL2lvEGKBO6WyoQmhMJDBfhkLFyxywzsDbNruisA9nvCZ51o9EWVZTbu
	 0G8Db51SCTJYNOhb47X7XRHk/SIKx0QpF0CCZ0g59Usg12cWfNwWUfl7xeJdadGFQ5X31
	 iyhDC5j09UDfrh+9BnmvqHEwgqNk6lrHz2DG4N8Jb1TH0N0O+N3aseXPhdaj9JMPfk5h0
	 KoohdmYcXup5DxwntHsh0L6GdhoDg64u7iT0BWPP8KKRRGkuNPSUF6Jyu9DaYDRp75A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y1Bqaoq0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xV7p9lq+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XirLuB1+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Tdv0RrYR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BB8606A336;
	Tue, 15 Dec 2026 10:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BB8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Y1Bqaoq0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xV7p9lq+;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XirLuB1+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Tdv0RrYR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 56C1322236;
	Tue, 15 Dec 2026 10:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797331576; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MLX3LTnIjmcbUIfDtBDj/9BiZuwnbbJ1R+rYa6AeVwU=;
	b=Y1Bqaoq01EyVkx7ZdWs/TijeXYQ3Qa4/TB12PyDXwD3p5Nv+Rnh95EoGO7LO3mieVjO3Bn
	eudMpMM9aC7jahsareIzaVRVU23NYexMI5zy0aNQSKXkZAP/B5vF2NT0jXwYzs3PXe2H45
	ykaXgwnxcnbhoKjFa9uTQ5jRjBPw7T4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797331576;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MLX3LTnIjmcbUIfDtBDj/9BiZuwnbbJ1R+rYa6AeVwU=;
	b=xV7p9lq++Dy8pk5SnxBZ5e/UwEEX/MQ1iTJfDjQvhIhSr/r21erJxHkqQFz/1MXo9zfaTm
	sJWXWgT35tCnVoCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=XirLuB1+;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Tdv0RrYR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797331575; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MLX3LTnIjmcbUIfDtBDj/9BiZuwnbbJ1R+rYa6AeVwU=;
	b=XirLuB1+M4iys/9Jkmf4bw6e94+WhSMaZFn8Ly3cq0s2WDCgTOrlTNOLdtdHRn6dD4TtAd
	QIYj/tm0gTcCXTNEi3VmQV4uBqiatbUVdFxKQrNPGSdPhIKfkELYgtKJAuus08hvbDG/ej
	EMMPmEqfHV67JGnRNLt17QENUvqCkew=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797331575;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MLX3LTnIjmcbUIfDtBDj/9BiZuwnbbJ1R+rYa6AeVwU=;
	b=Tdv0RrYRflbhgTCLoPw0nnG6+NtNDwhfibXR4poizF1dRrzjhgqPEloiWqVuX4SaZHuNb3
	zKBYqoq31BWPmpDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 074B91344F;
	Tue, 15 Dec 2026 10:46:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id pdBLOnYaIWtTdgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 10:46:15 +0000
Date: Tue, 15 Dec 2026 11:46:10 +0100
Message-ID: <87a4m64ya5.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: 0xAtharv <atharva.a.vartak@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: timer: re-evaluate read unit size after sleeping
In-Reply-To: <20261215040202.165948-1-atharva.a.vartak@gmail.com>
References: <20261215040202.165948-1-atharva.a.vartak@gmail.com>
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
X-Rspamd-Queue-Id: 56C1322236
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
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
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -11.01

On Tue, 15 Dec 2026 05:02:02 +0100,
0xAtharv wrote:
> 
> From: Atharva Vartak <atharva.a.vartak@gmail.com>
> 
> snd_timer_user_read() computes the record size from tu->tread once,
> before taking any lock, and keeps using it after dropping ioctl_lock to
> sleep.  A TREAD ioctl issued in that window switches the record format,
> so the reader wakes up and copies a record larger than the size its
> buffer was checked against, writing past the end of the user buffer.
> 
> Compute the unit under the locks and re-evaluate it every time they
> are re-taken.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
