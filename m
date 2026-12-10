Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891591;
	b=jFl/0HGQa5wn7gnjOs8fgeDbMQ3Db2T3Uyd+NiwrQ5KASkitIqBF+plmudDYp0eMTtee
	 ZJG5Vkqx+yWaq7hfsy4avLi2Xo6ffg9GNczj+yrPUmvXLVjPmZFOfY10btULmca0GdUjm
	 kQTpo33HFxCkVTjri38R19oclBMU1+7VyfYO9k8xeFlvVbqxWErH3Xu2YHvQoWHSiQDIH
	 QtthnvnyXkxefG9/HoM3LsEWbVy6ktoQtHeFZ4p9cGtsMypptrZWLfCjYmFYJZLbYpgTS
	 twYARCd9DuvxA1x8ygSnO5acwtpiYuHLOEIgAhMXLkbwLnrJy+J5mI5V7QAJHbWZd1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891591;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=HYFlpgUHXHYNwqFhOp6MpNBt3QwaONhbkdQKh3k+Qi2wNYyP9vu4hcNdnAa187pV6b/3
	 4ricxFc6jyxmJsA2Bn9Pi0cz2DbdNO/lyPyY9weZljn6/csUaCDZhb8d77lhzmJRUrXAc
	 kmFqF0NsIQY2H5Zk3nNTLJXo4McdP0+gkeGs13ZJxiv3uB93GC2XYAg1J2Q31IXbDbO4q
	 TYbxZQZ3sokhBwZsyNLBizdweYCf0pO1Dz3Y4NDCEf8ES9PMYY/jWEIGTko82Nrcw+Cxr
	 9LBVUayxciIh5pPF+vRhq2BS3+JtWT8KuK0zcuUfKkmyN/s/91Ct5pXLXSlH2Y1xiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sjue9XFs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sjue9XFs;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9CF606A680
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9CF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sjue9XFs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lguoCUPB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Sjue9XFs
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3FA651F848;
	Thu, 10 Dec 2026 08:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796891588; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=lguoCUPBCLIPXEJYmPjl4ut3RpHkF5QEgPlhWpLt6RTqW6PNp2wxyPVNdF6X57VnRd8842
	5PSVsvu6SRFG5SI1NadAw9Rvguj1d4U+iflQ0wwKeOuVhPneRGUuUEL0dDX3+ruosQKBTR
	LrxY9AdVQwqZdCFmNw0J/qmIDPP+Y/Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891588;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=Sjue9XFsmNJX1FCPN2Wdq4InboJ1JdQHQiAirUiUfphombuhSVPYXeil+jEv1qq03FFOmM
	5u9iaiwxf0btPsBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=lguoCUPB;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Sjue9XFs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796891588; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=lguoCUPBCLIPXEJYmPjl4ut3RpHkF5QEgPlhWpLt6RTqW6PNp2wxyPVNdF6X57VnRd8842
	5PSVsvu6SRFG5SI1NadAw9Rvguj1d4U+iflQ0wwKeOuVhPneRGUuUEL0dDX3+ruosQKBTR
	LrxY9AdVQwqZdCFmNw0J/qmIDPP+Y/Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796891588;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kc4OoAZjI5AMSpnheuryEvWOPkz8Kl9KWoPswwzBfwk=;
	b=Sjue9XFsmNJX1FCPN2Wdq4InboJ1JdQHQiAirUiUfphombuhSVPYXeil+jEv1qq03FFOmM
	5u9iaiwxf0btPsBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F38A713527;
	Thu, 10 Dec 2026 08:33:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HMeTL8NjGmt/aQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 08:33:07 +0000
Date: Thu, 10 Dec 2026 09:33:07 +0100
Message-ID: <871p7pa62k.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org
Subject: Re: [GIT PULL] ASoC fixes for v7.4-rc6
In-Reply-To: <30b6c00b7c5f70fa8f19a8b013cca2bb@kernel.org>
References: <30b6c00b7c5f70fa8f19a8b013cca2bb@kernel.org>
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
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,vger.kernel.org,alsa-project.org];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 3FA651F848

On Wed, 09 Dec 2026 23:27:45 +0100,
Mark Brown wrote:
> 
> The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:
> 
>   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc6
> 
> for you to fetch changes up to 3bb8ef7119298ae3e24cc787d719dd79b60546e1:
> 
>   ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)
> 
> ----------------------------------------------------------------
> ASoC: Fixes for v7.4
> 
> This is actually mostly quirks, though we do have a couple of bug fixes
> for TAS2738 and RT712 which were causing regressions in real systems
> along with some Qualcomm and TAS2781 overflow fixes.

Pulled now.  Thanks.


Takashi
