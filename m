Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129938;
	b=JtFqyOteu4yfe64k0i6ikEPFxmBfDzDMOlzwoQ2KK4F/syiCtmhxurnbBuJSFt4Ix4sA
	 HlTctkjfm32B3esqqpli2Brvm4VOwyLrXbxe3jRZTJmBDX6uqGw3LmdoEmRb3UW89h82Y
	 HPv7gACRhH0WPtBuwXygmQPjYRd08UYE0V26BbVHbBoLA/ki2WhBQPuyZikTxxgkYqVaG
	 phyIBohnx+p+FXBMBJA8ZijmwgSCveSklWmH2NYDIlc+xIvViF/IbRIoyd42PUu9i/bE+
	 BUV7COxDGgpWGIhkXlzCt5I50qAnsoQIp5g4xezA5xl/Q7cwhV9dja8D6c063+nI+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129938;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=6zfkp0Ggqa2PIFC6GMjtNsHD93/Zmw9BZFgqayqpZkU=;
	b=SrSkAlGHm1vywqi9CfEu4j/J/l+NFoZ6f2CZewZPgzlpGje/xAAki9OAB8l8VWj2ozII
	 yuAbErR4tP7a8MlNofOUHKkGHYqbZLdUHJBtGKLor0wD85MPKFsNl6eT+PkWr/FekMVlU
	 VubhAD+gFNSJl7wgfN5qNXGyIIM2FKu7T236/NphUEk8WjrBSMcTVDq/HdGQcwOnFv8bW
	 KVsoSLsi39SXqkqLOZNW9yBomU8wWsbDTV4cCLa0E5WuNF+D1der8nV2VC3TKN4co5IvN
	 vXn9D54ls4I7FyyCEwAJn08rXTiTZpbeDAVbuDBv6PoznkrStWGjvMGuXqHCypn/iqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oCgZDya4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Rv4XWR4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oCgZDya4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Rv4XWR4;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011F0606A31A;
	Tue,  1 Dec 2026 12:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oCgZDya4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Rv4XWR4;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oCgZDya4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Rv4XWR4
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 941D722283;
	Tue,  1 Dec 2026 12:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796129928; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6zfkp0Ggqa2PIFC6GMjtNsHD93/Zmw9BZFgqayqpZkU=;
	b=oCgZDya4s2q/UqAVPezd/ndjDHm4zjpY6tVpdCS8ThQT5l1xn0RsoQx7HlQO1tc+K0DiS3
	JksqCd3BklLI2ZRqmvGg8Goqinf8k0SzrgH0MaLJC/r1OqRXBLLuw0OVfbyplhH2pI797K
	2Mp+/+kqM7eh+TIp1BKg7OuG5Zk2j5c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796129928;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6zfkp0Ggqa2PIFC6GMjtNsHD93/Zmw9BZFgqayqpZkU=;
	b=1Rv4XWR40LW2euTuMrNCUE+2wiTQw7UrwDgOX8GfzkgYELUmqbYovxVCZJHCgeqG1pna7g
	Rb3bI13PKcASA1AQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=oCgZDya4;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1Rv4XWR4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796129928; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6zfkp0Ggqa2PIFC6GMjtNsHD93/Zmw9BZFgqayqpZkU=;
	b=oCgZDya4s2q/UqAVPezd/ndjDHm4zjpY6tVpdCS8ThQT5l1xn0RsoQx7HlQO1tc+K0DiS3
	JksqCd3BklLI2ZRqmvGg8Goqinf8k0SzrgH0MaLJC/r1OqRXBLLuw0OVfbyplhH2pI797K
	2Mp+/+kqM7eh+TIp1BKg7OuG5Zk2j5c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796129928;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6zfkp0Ggqa2PIFC6GMjtNsHD93/Zmw9BZFgqayqpZkU=;
	b=1Rv4XWR40LW2euTuMrNCUE+2wiTQw7UrwDgOX8GfzkgYELUmqbYovxVCZJHCgeqG1pna7g
	Rb3bI13PKcASA1AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 39C10133F6;
	Tue,  1 Dec 2026 12:58:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 9oqEBIjEDmu5bgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 12:58:48 +0000
Date: Tue, 01 Dec 2026 13:58:43 +0100
Message-ID: <87h5gxyx6k.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?GB2312?B?0Ozqz8/o?= <xuhx@hust.edu.cn>
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: emux: drain open hwdep users before freeing the 
 emux =?ISO-2022-JP?B?c3RydWN0dXJlcxskQiFKGyhCVUFGGyRCIUsbKEI=?=
In-Reply-To: <2c8f286a.4b1b.1a2317763ce.Coremail.xuhx@hust.edu.cn>
References: <4c7f9772.192e1.1a17d5c2ed5.Coremail.xuhx@hust.edu.cn>
	<2026102727-data-sequel-ce41@gregkh>
	<35d1dcaa.43a0.1a22fa163f1.Coremail.xuhx@hust.edu.cn>
	<2c8f286a.4b1b.1a2317763ce.Coremail.xuhx@hust.edu.cn>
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
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 941D722283

On Tue, 01 Dec 2026 12:57:17 +0100,
ÐìêÏÏè wrote:
> 
> Update: this is still present on v7.4-rc5 -- the identical hwdep-fd hammer across snd_emux_free() yields 113 slab-use-after-free reports (snd_emux_hwdep_ioctl at five dereference points plus snd_hwdep_ioctl+0x11f reading hw->ops), so the open/release accounting + drain-wait patch still applies as-is.

Thanks for confirmation.  Could you submit a proper fix patch for
upstreaming, then?


Takashi
