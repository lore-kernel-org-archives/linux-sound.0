Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274784;
	b=yOiW48dmDDY+mMD/zDR8mXylWyhAwFX4MZnyy46dGW0Fy9ThUSZTUpNdXO+WbNqXZZ3T
	 OWy8LJ18aNkKVcv4e2L7GoXENnD1kJk4FoKvBKUZJCAKdgsCtndWoTPGzNFutIchOH8a9
	 C0tpAcn4z8EOmhI2N0xkj+FJk29ObA5Yi58SoTssDwkNVh0LjoOQ2k35Yi9JHCoeOwa1O
	 cbM3+AwLuNDHZfx0Y7pLqMyY3FFCM9rie6+nKbIlLeEhvRVqLa4xJvS3CptU8tHibazSt
	 qsZkToTyCey/3h/Az90yRVsWLigZ9xG6eXsA4XsfWJxZbZnsoLN2hpmZYMDs+cEyv/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274784;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=lCVdmbwOhB+3pRjHRd6QN75UKD7MPqrNI6zYTi7oXx0=;
	b=NgAQ6E3SQOkphqH02bkwWrPsZdA8Aklgdygc8BOGD4ZsDZb3Us58UNMFXg6T9iW0gZoi
	 EQKPbbJnYCzMKykdq14GJjWjcncs72hqihTo84l0Gcy5UnoCsYWzSpRvlfx2Kg9Kzq+kY
	 HlIP7tEmElcUNMxtkHym7TTH2mQR3hLOynxRP+1ByyvOqZUQgZUpCBg6mUYeNY60iuhQD
	 BssjG4E7XiwYYmnZeYOVyCX0HrofhH34b4NjbwwOTHvoYzfdvJcYWRU6IrR+rAmV7oBvc
	 /0xKboPLqNjLGHws+w9O8Uui6S2ajw04XO4l8tdbjSB7TjvaASWUlDwhR0+jyyPjtJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lhrYr6gc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="fAgUY5/8";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lhrYr6gc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="fAgUY5/8";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEBD606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lhrYr6gc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fAgUY5/8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lhrYr6gc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fAgUY5/8
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 94B89228F6;
	Mon, 14 Dec 2026 18:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797274781; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lCVdmbwOhB+3pRjHRd6QN75UKD7MPqrNI6zYTi7oXx0=;
	b=lhrYr6gcTiBWH0g6V7GUujuSf2W1tn7DQpGa3V0KUivKZv4E/8vkZW840GCFqN3E124ZES
	sbjUMHYn8x9Dt2OCLZoL/czxFte8CI9MkNhtDcwNUCi6oA3Ec9RnErY2ovLF3OnK1ARHiy
	D5pMRddWpwhQMqlkfSUaEbAqGXlfhhg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797274781;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lCVdmbwOhB+3pRjHRd6QN75UKD7MPqrNI6zYTi7oXx0=;
	b=fAgUY5/8hlNz6IDwB1lbvkqx+9jY4OlT9jmSztD5iuXX6jQuSo5VL2yY/nfQlff/zuFu8a
	mdimeIpdMCOXfFBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=lhrYr6gc;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="fAgUY5/8"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797274781; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lCVdmbwOhB+3pRjHRd6QN75UKD7MPqrNI6zYTi7oXx0=;
	b=lhrYr6gcTiBWH0g6V7GUujuSf2W1tn7DQpGa3V0KUivKZv4E/8vkZW840GCFqN3E124ZES
	sbjUMHYn8x9Dt2OCLZoL/czxFte8CI9MkNhtDcwNUCi6oA3Ec9RnErY2ovLF3OnK1ARHiy
	D5pMRddWpwhQMqlkfSUaEbAqGXlfhhg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797274781;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lCVdmbwOhB+3pRjHRd6QN75UKD7MPqrNI6zYTi7oXx0=;
	b=fAgUY5/8hlNz6IDwB1lbvkqx+9jY4OlT9jmSztD5iuXX6jQuSo5VL2yY/nfQlff/zuFu8a
	mdimeIpdMCOXfFBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3937C1344F;
	Mon, 14 Dec 2026 18:59:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GOvDBJ08IGtFSQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 18:59:41 +0000
Date: Mon, 14 Dec 2026 19:59:40 +0100
Message-ID: <87qzfj4rj7.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: maoyixie.tju@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usx2y: Submit the playback URB in hwdep PCM mode
In-Reply-To: <20261214-usx2y-hwdep-play-submit-v1-1-d0d465a4a1f2@gmail.com>
References: <20261214-usx2y-hwdep-play-submit-v1-1-d0d465a4a1f2@gmail.com>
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
X-Rspamd-Queue-Id: 94B89228F6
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
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -11.01

On Mon, 14 Dec 2026 12:13:12 +0100,
Maoyi Xie via B4 Relay wrote:
> 
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> Commit a829dd5b3840 ("ALSA: usx2y: Coding style fixes") split the
> prepare and submit check in usx2y_usbpcm_usbframe_complete() into two
> checks. Both checks prepare the playback URB, so the URB is never
> submitted. In the hwdep PCM mode, playback then never starts. The
> playback prepare waits until a URB error stops the streams, for example
> on unplug.
> 
> Submit the URB after preparing it, as the code did before that commit.
> 
> Noticed during an LLM-assisted review of
> usx2y_usbpcm_usbframe_complete(). Reproduced in a userspace harness.
> Not tested on hardware.
> 
> Fixes: a829dd5b3840 ("ALSA: usx2y: Coding style fixes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
