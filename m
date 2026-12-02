Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200645;
	b=F1zhfYGq82XQq/PjtW7tZe+L4votPWyAb2viLXmX8UuhNsidEFddU6X6j3IZFYRaRW/5
	 0HVawvIUMQlaJmC1glQYUcpDmmWtxYcnRAaOX9w6bs0ZH5b2b6pHXS5cVW0UANcRU14g3
	 Inhy//DhbCCMGgA9hqCV3YrkfaKjSLcqQua7HT6xXA4vvMGV1pIlGIMkn4wta34EF2zSe
	 LW58HiCrQyxNCFc7WS1ZN3V2hKeBmzcP5boP6jfB8vEdqshqpfnr7Pzwb3JUwBbxl8wbG
	 CwolIgvWJSsJnVduWIhejwCde+BdDZcT6IInxCK0JRVa5mcxzIN+OfDOZ+gAtCvP9ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200645;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=uu6rPmmrweRxbisEbhY8ZZx6j1IhvYiuyMCbQ1AT9hY=;
	b=WH+OWS1ZmqUV/qBxCLipfCH3zJEElBJgFrcqW8YWqPkQ6L7pQgnzg3CriiKcSint9Wfk
	 DEqmXxrMiVglkYerdUeh3igrhRbcNpV5qnp58i1FHjoltBSDa49dR8LZm+dhQV7/QcNaQ
	 aQaHAr4V9KYx7iN/bY2zryTItjkcGXoCSscEAsF2JDqJfcWQtW63l+skhif3aftYS9eI8
	 4bLRV3TciYZxMInQwvI3MD8vQ2Cmeb2i2u7K3+YZhtZhsxMSValnBC4I/p+axaN4zYLvj
	 pHe5xc3/ASI4T1386ul49f8Cv+vbZj6vEnJ2te7Vv4sAQOO5MVO+bBcH5foKAMri8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="adQ/XTDE";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d7Hfbuyq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="adQ/XTDE";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d7Hfbuyq;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C08C606A682
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 08:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C08C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=adQ/XTDE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d7Hfbuyq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=adQ/XTDE;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d7Hfbuyq
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9AED9223B1;
	Wed,  2 Dec 2026 08:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uu6rPmmrweRxbisEbhY8ZZx6j1IhvYiuyMCbQ1AT9hY=;
	b=adQ/XTDEaHHNOv+Pli63Az6826Fbso+oPIq0h/jdIiSpqv/rujtwBvrkaPpCH4ZOaExaec
	4l6b+y4L7aUN3XtlDexfvxhbY9Tuj6/HT502fKliXa4Gjp7e4mo//vqKmw1umglBuWLZ2P
	f4bqbdxqn8kHnyRxsEb4M9HJq0d1VrQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uu6rPmmrweRxbisEbhY8ZZx6j1IhvYiuyMCbQ1AT9hY=;
	b=d7HfbuyqIRHpBSFF3UyR15NdwwWaV39U5gjsTKRIdzWc4ozbZSr0jENtGISvZgK7ALdvG6
	dHh8BLcDsKm3jHBg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796200635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uu6rPmmrweRxbisEbhY8ZZx6j1IhvYiuyMCbQ1AT9hY=;
	b=adQ/XTDEaHHNOv+Pli63Az6826Fbso+oPIq0h/jdIiSpqv/rujtwBvrkaPpCH4ZOaExaec
	4l6b+y4L7aUN3XtlDexfvxhbY9Tuj6/HT502fKliXa4Gjp7e4mo//vqKmw1umglBuWLZ2P
	f4bqbdxqn8kHnyRxsEb4M9HJq0d1VrQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796200635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uu6rPmmrweRxbisEbhY8ZZx6j1IhvYiuyMCbQ1AT9hY=;
	b=d7HfbuyqIRHpBSFF3UyR15NdwwWaV39U5gjsTKRIdzWc4ozbZSr0jENtGISvZgK7ALdvG6
	dHh8BLcDsKm3jHBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2999713505;
	Wed,  2 Dec 2026 08:37:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3hMJObrYD2v+dQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:37:15 +0000
Date: Wed, 02 Dec 2026 09:37:14 +0100
Message-ID: <87tskwxemd.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	jikos@kernel.org,
	bentiss@kernel.org,
	tiwai@suse.com,
	perex@perex.cz,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/8] the Topping M62's and E2x2 OTG's vendor controls, on the component framework
In-Reply-To: <CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
References: <20261018205711.168291-1-mikhail.v.gavrilov@gmail.com>
	<877bjdai6n.wl-tiwai@suse.de>
	<CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Tue, 01 Dec 2026 23:28:44 +0100,
Mikhail Gavrilov wrote:
> 
> On Mon, Oct 19, 2026 at 7:17 PM Takashi Iwai <tiwai@suse.de> wrote:
> >
> > Mikhail, this can't work for upstreaming.  You expanded your series in
> > the very last day of the 7.3 quite significantly.  That makes all
> > patches mandatory to be reviewed again, and it means that it's not for
> > 7.4 but for 7.5 in the next year.
> >
> > And for 7.5 stuff, now is the worst time for review, as the merge
> > window for 7.4 was opened today.  So either have patience for the
> > future, or try to fit with the kernel development cycle.
> >
> 
> Hi Takashi,
> 
> A gentle ping on this series for 7.5. v10 still applies to your
> for-next without changes.

See why it's not good to post a large series at a wrong timing? ;)

About the patches: I haven't heard from HID maintainers about the two
HID patches yet.

Jiri, Benjamin, is it OK to take this series for 7.5 via sound tree?
  https://lore.kernel.org/all/20261018205711.168291-1-mikhail.v.gavrilov@gmail.com


thanks,

Takashi
