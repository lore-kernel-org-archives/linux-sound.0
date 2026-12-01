Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112048;
	b=46p+3LaG1WBOkAkXgyWcEkcCJpUE+cOXdDqTuWpjNQlIkMT4CMNoMvsX907sz0izVAQy
	 zCiDk1ID9zJrRSTpXOrUbvjJr3Cy7EY+tlhiqnGzf7g9tWuqaKf7txrLGBBFTrGDg2IEq
	 HlI0Lz9V2pIn6SueOO3+8ERs65b1yNkYsgEIPxmStmwTKoOKITfHU9Gbzv4EM3QL6euS0
	 RrRMqm3ysA/V3cfwl0xkJj/+Lo+IQFTIODnpu9kh5yMpVgvPktwQQE6JJZTJ8Z8K5RIjr
	 ZQXyPYqagTBkdX80y38jLdShRJkslXdhgDPKP5c2BT/hZKhGIEOzM/HVpmysYdEJDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112048;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=7vuKvXGFbivqSRd46h5O8wkJgLYiGAm8VMpDVP+aQ7Q=;
	b=TlKQoJ/FSUbeA9Sk+MNZiVrD6TOq1SZyJ5Ucp15LjpEE31qSXIwtnlv9I4QLLpnQWhEM
	 U0pfo+FOWkNEuZjpxuTwiNiyei9dMwp6MyQyfkr+cXNj6hthdYGKNx8dLeaZh/I8a2EDq
	 y4gHPrIj0/lo+0AguQ2uHwvUt+MoSqxT2+aghzV+t7m3D/ees5w0V+Re/P09AUfpD6ONx
	 wNAK4/U/Ew9d1aFHF2XleihdHaeA9oeyMzFMaPoGqxPUdgIfBRk8WOobvjxVJn0kKqab+
	 dMQSToP2P0SNVafycfz9GKgdeDoRTpR/UXchRKfO4PZthJEVLYs1Szg2Nh8xE776l3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1rvkq4+v;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IAoMaSDE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1rvkq4+v;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IAoMaSDE;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B9E606A327
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 08:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1rvkq4+v;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IAoMaSDE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1rvkq4+v;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IAoMaSDE
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5ED591F7EC;
	Tue,  1 Dec 2026 08:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796112046; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vuKvXGFbivqSRd46h5O8wkJgLYiGAm8VMpDVP+aQ7Q=;
	b=1rvkq4+vDhwIgnWwuZIBvuw6LQoEdZb5mXC5WbJekyWw6v2AJNFq80mYscHc1qu8vyBTFS
	RDl63A2lu/W4C4FH6y5bYpeYj5XsQ4k4/fco38qSczm1J3nENV3KxfI/O1m2x+Nvpy4MqE
	Ptvfd267UVQK+jC15MWEqC/d6oTST1I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796112046;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vuKvXGFbivqSRd46h5O8wkJgLYiGAm8VMpDVP+aQ7Q=;
	b=IAoMaSDEs969AU6uwUA8zENrsSr5F/6zXVgXf37/W/5EckTdIMXLAWldudlpfLeEVOnlyM
	+u/jiyerg6VFA/Cg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1rvkq4+v;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=IAoMaSDE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796112046; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vuKvXGFbivqSRd46h5O8wkJgLYiGAm8VMpDVP+aQ7Q=;
	b=1rvkq4+vDhwIgnWwuZIBvuw6LQoEdZb5mXC5WbJekyWw6v2AJNFq80mYscHc1qu8vyBTFS
	RDl63A2lu/W4C4FH6y5bYpeYj5XsQ4k4/fco38qSczm1J3nENV3KxfI/O1m2x+Nvpy4MqE
	Ptvfd267UVQK+jC15MWEqC/d6oTST1I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796112046;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vuKvXGFbivqSRd46h5O8wkJgLYiGAm8VMpDVP+aQ7Q=;
	b=IAoMaSDEs969AU6uwUA8zENrsSr5F/6zXVgXf37/W/5EckTdIMXLAWldudlpfLeEVOnlyM
	+u/jiyerg6VFA/Cg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 117EB134E9;
	Tue,  1 Dec 2026 08:00:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id PXJ7Nq1+Dmt2NgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 08:00:46 +0000
Date: Tue, 01 Dec 2026 09:00:45 +0100
Message-ID: <87zeupzaz6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Walter Weber <walter.weber@rwth-aachen.de>
Cc: <tiwai@suse.de>,
	<linux-sound@vger.kernel.org>,
	<g@b4.vu>,
	<perex@perex.cz>,
	<tiwai@suse.com>
Subject: Re: [PATCH] ALSA: usb-audio: Fix Scarlett 8i6 Gen 1 router source numbering
In-Reply-To: <20261127210737.57307-1-walter.weber@rwth-aachen.de>
References: <87h5iiaxrc.wl-tiwai@suse.de>
	<20261127210737.57307-1-walter.weber@rwth-aachen.de>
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_FIVE(0.00)[6];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 5ED591F7EC

On Fri, 27 Nov 2026 22:07:37 +0100,
Walter Weber wrote:
> 
> On Mon, 19 Oct 2026 10:40:55 +0200, Takashi Iwai wrote:
> > Applied now.  Thanks.
> 
> Thanks! I can't find the commit, though: s8i6_info still has the old
> values in all branches of sound.git (including for-linus and
> for-next), in linux-next and in Linus' tree. Could it have been
> dropped? The original patch still applies cleanly to the current
> for-linus; I can resend it if that is easier.

Looks like it fell into a crack mistakenly, sorry.
Now applied (again).


thanks,

Takashi
