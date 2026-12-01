Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112160;
	b=CuQdezPBzZbZWANNuzCs29kRDJHl4ZcWa5fBRbnpiROmUButCbOJ/bbU8ERF7oYFiypi
	 kqHjHMbJoVO5G4k1J7yBvZzUVm056AaWZvdpGJwZP0e+HmrAsmHvbzoalaRbGQIn1B5XO
	 t1sfYibTisCe//hbXR/EtOQiv6k5WEtjmSUHNWZFldXvVgRU5kpPjQLdcm+fVJphFiaTI
	 q00M3sI2IO1DGlEtB5rYP6JTtu8lxkkeFj307YBYhuoMo/zrpXPbkkH5IbY/tOZ7xi7Qh
	 TyR4mQ1u+LvR9yKqQkHVrCOkcbOMCAZ1f9FSKLYCdMAomQ7jAIsjRvuQ2dRraBr3bNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112160;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=GJU3BK77MnKXfJABXts0ZsmRF3duXoKQ27EZyh5QRqg=;
	b=ud3e0Z6sDPUiiF1RyYzDbnk4RdtZeiT3i6CuUSK4ZfusZQGN4y2Ap/EgZ42FNziho6g0
	 fBgW2kHbnUv3HyJBYEEyBjLxiX0BprRcXqOC8QFcln8PVVB65zOt9VWTFZG7wijDS2JJ3
	 CzT3Woji7A5+pgWOCGwkmiMxEgTgfJ11N8bj2thdcVPeN7XxV3dxXNSuHkbK9TmWtxfKk
	 Yf0NPwFny69sJJg86FX75KRpmCmYgJRNVcsRYbtkwJaEuULvkhru9M1I7b0C02VeuupLg
	 dU5OKiOKVx5yLx+2afA1zbioJMNrqO1QQHPhtPPryU3XhAagSmZvTewuaAgGU8leJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aW0zTuBG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=E2mAlDgR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hmgPLmZL;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Im1v+d1l;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF44606A31A;
	Tue,  1 Dec 2026 08:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aW0zTuBG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=E2mAlDgR;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hmgPLmZL;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Im1v+d1l
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 976C6223B3;
	Tue,  1 Dec 2026 08:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796112157; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GJU3BK77MnKXfJABXts0ZsmRF3duXoKQ27EZyh5QRqg=;
	b=aW0zTuBGQSaE6BBUkwMnJ2Z23V0sN+RvYqj5/VMLwmMEUC0z+dBS+nQhuZ3eoxQlQA2HA/
	Ef3gLanvWZbtw88toqFVVZLJJEQux/GJ9Wv4VHdlBkqYBwACC3vNsiBfxwDYuMUJemh88E
	jsyhBnE8b/J/PA+r2yyO6uDp8wsKV3I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796112157;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GJU3BK77MnKXfJABXts0ZsmRF3duXoKQ27EZyh5QRqg=;
	b=E2mAlDgRjjIYeDb3U1HRQWxQqrPf2kmxFPuoxpCVT1usJ8iUo4GVURXp/dV+QnfyBTdS0m
	g+K01aBIL6uTNLCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=hmgPLmZL;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Im1v+d1l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796112156; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GJU3BK77MnKXfJABXts0ZsmRF3duXoKQ27EZyh5QRqg=;
	b=hmgPLmZLty0UsteHbXRkphrcedTBby+ad7BqMykh5lcH1vvIpjMUOYTSB4kLwDSJctXBmi
	5fk+Cyyvz6PUxb/y0NFI1lAdvPjUlueG2iw2MAKZXheGqRK8xxucZp/ZYxYOhmEahciVfL
	aWNBIFIAVofvsHEcKbJWMmKAEnXQGRg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796112156;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GJU3BK77MnKXfJABXts0ZsmRF3duXoKQ27EZyh5QRqg=;
	b=Im1v+d1lzzyc1utuGeUjnEEwJI40aoa9/EzReMuvfJTlUY3QVscwPrATzCyHDWidel19Ew
	K+78ymPFdVQO0uBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4B6AC134E9;
	Tue,  1 Dec 2026 08:02:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id sE9zCBx/DmubNwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 08:02:36 +0000
Date: Tue, 01 Dec 2026 09:02:35 +0100
Message-ID: <87wlptzaw4.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: ctxfi: wait for a running system-timer callback in the free path
In-Reply-To: <20261126202600.1-1-xuhx@hust.edu.cn>
References: <20261126202600.1-1-xuhx@hust.edu.cn>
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
X-Rspamd-Queue-Id: 976C6223B3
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
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,hust.edu.cn:email]
X-Spam-Score: -12.51

On Thu, 26 Nov 2026 13:25:18 +0100,
Hanxiang Xu wrote:
> 
> Currently, ct_systimer_free is aliased to ct_systimer_prepare, which
> calls timer_delete_sync_try(). While ct_systimer_prepare() must remain
> non-sleeping because it can run under the PCM stream lock, using
> timer_delete_sync_try() in the free path is unsafe: if the timer
> callback is concurrently running on another CPU, timer_delete_sync_try()
> returns -1 without waiting for completion. The caller then proceeds to
> free the ct_timer_instance object, resulting in a use-after-free in the
> still-running timer callback.
> 
> Replace the ct_systimer_free macro with a dedicated function that calls
> timer_shutdown_sync(), which waits for any running callback to finish
> and prevents the timer from being rearmed before the instance is freed.
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>

Applied now.  Thanks.


Takashi
