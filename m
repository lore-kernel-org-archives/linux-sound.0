Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243216;
	b=nFulDZTbGF8Fy0canWFeenCoWQVe++avaPcMRbvpDFxBVOZPSK+cIWGzioMBr4qVAsLP
	 K2a9plalQTdN63q6I8pLikzpiycIdPSqypdwb1GxBmnmQI35hB24TdPqALgvJ3ntD8+yU
	 Dvi6rnBpY0jynzsKuzZFPAk6Z8CoMt7XZP11AQmF+ymxEjwI7eUe944jZfNDkVm4G23Nl
	 lkge7cBGKDkWohlXcGw8Gu3Qb1ONQHwg0R4Z2xdiPxaFiJ45zv5iVZTk/TAbQPmEif8kF
	 4eEjp51BSrl4fKcJKkWEzVBPo31gN9mCaqi15Pwdw9FRfErlHE5hrpBO3UmtSwjPFhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243216;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=9+w3Ec8zw7kSW0yB4MB1gaexiYW8vcrTF+JIp/J76GM=;
	b=kOF06AO1gbJuFI5/SnRmD2900j4wWeVuqQw1XYzAWnew8iRdKKRtK9jtLl36lRblX1nY
	 CF6NwEq9rw0ZOETul7LKAcuXpkExtm1+3o1E5BVCa23fPzbKX3Mxkp+AAvW1MflYWZUq3
	 WphJ+RSoR/JbgJi2rUJyHfkDdtpRlSU5DXbzlz+aTnj2+RWOSireLzoxpIP35en4+bAJV
	 UW3RdFOPXLMZByuQDAPq97tmkNFr7uz/amV9rADD7b6r4iHtZuwtCVcTM9E2bIVWQD6mG
	 5488Wl3wsDsEV1EzqwwnSogQ4f/5LX8hwiRa6Hp19xvwM7hGC3fvtV6OypmR9pbjMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0WNTBfAA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CbUm0CPV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0WNTBfAA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CbUm0CPV;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F570606A327
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F570606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0WNTBfAA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CbUm0CPV;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0WNTBfAA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CbUm0CPV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8C5E620123;
	Mon, 14 Dec 2026 10:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243214; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+w3Ec8zw7kSW0yB4MB1gaexiYW8vcrTF+JIp/J76GM=;
	b=0WNTBfAAzOu4evBFTHoHXDa6sxLCJHYBgXCTlHdIknUTnbPija1MXY5L2SgsWYjgk2MIAm
	2wEIj1aEZxZ7EJh9DM0KC2rotGLwnzSEp8oFrXQaH1qB84DHorR77sgcO8lN5o+4kgkL76
	aZwtF8XHrPbBcVUz62brdNMK0EVSpa8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243214;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+w3Ec8zw7kSW0yB4MB1gaexiYW8vcrTF+JIp/J76GM=;
	b=CbUm0CPV5RD6HXg1OsDE/4TT6wHJ2n3PIdikr5QBzeNEa+SpIpCAECSW8eMyIKVT06vFo+
	7mBKTiyCi0vppzAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243214; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+w3Ec8zw7kSW0yB4MB1gaexiYW8vcrTF+JIp/J76GM=;
	b=0WNTBfAAzOu4evBFTHoHXDa6sxLCJHYBgXCTlHdIknUTnbPija1MXY5L2SgsWYjgk2MIAm
	2wEIj1aEZxZ7EJh9DM0KC2rotGLwnzSEp8oFrXQaH1qB84DHorR77sgcO8lN5o+4kgkL76
	aZwtF8XHrPbBcVUz62brdNMK0EVSpa8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243214;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9+w3Ec8zw7kSW0yB4MB1gaexiYW8vcrTF+JIp/J76GM=;
	b=CbUm0CPV5RD6HXg1OsDE/4TT6wHJ2n3PIdikr5QBzeNEa+SpIpCAECSW8eMyIKVT06vFo+
	7mBKTiyCi0vppzAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 48BD01344F;
	Mon, 14 Dec 2026 10:13:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1TNACE7BH2uxFgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 10:13:34 +0000
Date: Mon, 14 Dec 2026 11:13:33 +0100
Message-ID: <87pkv45fw2.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: maoyixie.tju@gmail.com
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usx2y: Check the playback descriptors from the shared memory
In-Reply-To: <20261213-usx2y-play-desc-v1-1-1882a972a517@gmail.com>
References: <20261213-usx2y-play-desc-v1-1-1882a972a517@gmail.com>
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
X-Spam-Score: -10.80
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
X-Spam-Level: 

On Sun, 13 Dec 2026 11:40:25 +0100,
Maoyi Xie via B4 Relay wrote:
> 
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> usx2y_hwdep_urb_play_prepare() fills the iso frame descriptors of a
> playback URB from the hwdep PCM shared memory, which user space maps
> writable. It indexes captured_iso[] with playback_iso_head without a
> range check. It checks the length but reads it again for the
> descriptor, and it does not check the offset. A process that can open
> the hwdep device can make the kernel read past captured_iso[] and
> clear memory past the playback buffer.
> 
> Read the head, offset and length once, check them, and return -EPIPE
> as for a bad length.
> 
> Noticed during an LLM-assisted review of a report from a CodeQL-based
> static analysis tool. Reproduced in a userspace harness under
> AddressSanitizer. Not tested on hardware.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
