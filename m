Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324261;
	b=titXJ9pvTM7e4fRfh5jgtFBTHMO3HHyp3OZD9UTs4mAAmK8cijtthPLy8WB1ODPxnt8j
	 Iw+EAFLLVh9Ns1Z0MXkUS7kTRn6gf8XG2PYfMlfE0+pea1RqBNvp0L7nGfyWbqOQXIdYg
	 22zwe6fyC1O5YJ6FsXvqxB8do/0qOXC6TNRXhhipEHFHiWH86btT5/uOcaZyVTcRA0GMA
	 w0uDFbGQkuZbPUYCkSP8wvCppWRC2aAZsIj+O2NzHFpCDi4kZtCtP1n/eQe7GXstBBz1/
	 tuUeOp0NGWeL31yEJeH6BXBojLjosmMIlB9CrReapC0fzrq5VWCa+S5b3FpfbfHtRNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324261;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=k4CCENGOz2YElv28BIGXpk0m+bzmmY6c4K7NRG9Ys3QXFkgVNU5xp5rtPmWY44IJJFIN
	 8iqI+T/B4IQxk9AnlvKfvfxMXxZ6Ur9hkhKhlQ9RhPnYe2Fz9vyTIcN4mA20CFIOqiqTj
	 azR1B0mGw/uZI1Lnc848cYtQf0WNCbr7ux1lktECjKtlNLRMRWTRsqWI0cjwvsXvuWIGL
	 Da+kRSlLaEZyEQOyuTH7YrSflgstAMX8Cg8KdrE0wcKTJlY1RGeGffLRLGrshPWBP8aLS
	 QzsabnfA/b7TUoxL3wO5Q2kwPXjTo57rv27xwAb36k59wcE8KLilHnC1Q+8PUaPRbVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UuJnrLad;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Gzg4Zgi3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j20BWUYV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vtWoHUpe;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ED8606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10ED8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UuJnrLad;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Gzg4Zgi3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j20BWUYV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vtWoHUpe
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E7F5C374A6;
	Thu,  3 Dec 2026 18:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796324259; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=UuJnrLadJp4W7ZBMXwzRNKBt3TJNSYejRrkfloOSj4lH9tthurWVKdN8If5X4nDHYoeOBs
	Cd2neik43GZlC8f40y/yYvRtrsfMwFaXBUiZ3ra8pMi26sWPB5Sv2Uto+tQoFJkWj5N42P
	KtXoibpujUl5Nz2huRks051YUkbpKdo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796324259;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=Gzg4Zgi37Do8VH9+egfWTZ8eV5qGEEI/vrRdOUwzo2Los7lOhd41LN8XxBA5Wu03hISJFf
	TgIKZitxckJpf6Ag==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=j20BWUYV;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=vtWoHUpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796324258; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=j20BWUYV4M9ZQ0T7jeykfUMFTeQWaGOGhR2dMAhi8QTS4F9e25xtJ16h1AvhDiX9YXyiSs
	0kE00lcWe3OThNWg+BR7LoYkwop4Y14Xu/kzgAsFftyoSiD2J1aUy1snNmN1JYzMn8eGun
	MeAsEae9srJymfAm2CtuseTxCBE4egc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796324258;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsjTIDK693ZMGuh+4BxuAsARfAqvh9Fg92cOmCkovL0=;
	b=vtWoHUpewe8aeY2EKqy328VP6tZpIfkQOi4hFF7TqzmrG3V1fgfWcT3pyxuLVrjD/moG9m
	CPnyeNBaYwa7lRCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A58381348F;
	Thu,  3 Dec 2026 18:57:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Zdb5HqK7EWt1MwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 18:57:38 +0000
Date: Thu, 03 Dec 2026 19:57:38 +0100
Message-ID: <87v75atcnx.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org
Subject: Re: [GIT PULL] ASoC fixes for v7.4-rc5
In-Reply-To: <4ff48ef22592a3820b724886ede3f438@kernel.org>
References: <4ff48ef22592a3820b724886ede3f438@kernel.org>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,vger.kernel.org,alsa-project.org];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: E7F5C374A6

On Thu, 03 Dec 2026 19:26:11 +0100,
Mark Brown wrote:
> 
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:
> 
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc5
> 
> for you to fetch changes up to 390cdd61a94732e60f69b435306898baa17f156e:
> 
>   ASoC: nau8822: reprogram PLL after it has been disabled (2026-12-03 10:53:28 +0000)
> 
> ----------------------------------------------------------------
> ASoC: Fixes for v7.4
> 
> A few quirks here, including one that fixes regressions on the Arduino
> Monza which finds it needs special casing with some recent changes in
> the generic card, plus a fix for an issue with PLL reprogramming being
> skipped on nau8822 which broke audio when streams were started and
> stopped quickly.

Pulled now.  Thanks.


Takashi
