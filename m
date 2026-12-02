Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227789;
	b=LjrHfz6byeCjIdMm4cy1gheuw/1jI+RqpZzeFSOYopYLzZPXFXGg/E6m2ANIAGVEuyuC
	 LP5N03G7iP+54Q1ytrcpfAXRqsohqE32iCN2i1dhB48ocCm6t/DPZ59GxjNtjJzH1oN2b
	 jrzzp0n21SKZnCX6pCr1xSU8AMuBpuTt3aeQQ2RV3KY8mmG5/BBgR6cDCKCsG6UqCHzSN
	 tcGCpTf2C228cy9xo0ER+I9tD9hE6DuJz8bHeWLfjRycfw5szjVvtSf6v2rGm0XIAr1A5
	 hVOkrYcX3jkPZAX1gCBJ/6XgMi7tqS+ZI43Lox8Ft2L6h0RwfMeLDQzivGdOkUsTO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227789;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=2l9K/Cwg+eaoxbeySu3pYQn/eiS8yel3WrFXGPKQwqs=;
	b=ONZFeSU91q2U20IsmS8kgqeaMf3TPVav2EOa2JbU8BLFisl64RIEGX0Vmhbt3q1TpePo
	 sD0a6aqrk1R2jbaOT3RVVc7LVbvbdn71Q6o359PTQOP5CLg/6gW5nPTzrqcuGqjFNDq5k
	 Z5LxVLtiMZaylvy4YJ+PfXhhJmMZi5JdyK2NJOQgppkqDRbgicrTuTbWHHE4emjpDy9b1
	 TuWL2y6dfenXNPUCTIuC9AMW7BEcwv8EcaeX7B4nuZFEt77Ev8oq4j7fbnzvEqYkobMux
	 90cHvzH2kO76yyk3UXFQaehsW0DQRI1V/driIYlGN5lalu4PQrZ7rF1zbukMy8vhKWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aIo2gpMi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="HqSG/+wb";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aIo2gpMi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="HqSG/+wb";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4717C606A32C;
	Wed,  2 Dec 2026 16:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4717C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aIo2gpMi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HqSG/+wb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=aIo2gpMi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HqSG/+wb
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2ED5C33683;
	Wed,  2 Dec 2026 16:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227785; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2l9K/Cwg+eaoxbeySu3pYQn/eiS8yel3WrFXGPKQwqs=;
	b=aIo2gpMiT+gxp6uIC15i7MvR2IGYmpduy/WRsF3gjOOLiExNASDSxEaLFl7QQbngVarT8q
	mQOe8l7g5tOuz+z/Q8p5IKlKsTc9391MHcmK1dqK22eXvmsRCEOIQJIWeZt3DZZ+DM5Oe9
	M5U75CYYWeLetcmitL3iSVLNVGWlDiI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227785;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2l9K/Cwg+eaoxbeySu3pYQn/eiS8yel3WrFXGPKQwqs=;
	b=HqSG/+wbYgXO9x2B3I1CaA8K1XXz4TVY4RgypZ+lqywUpDBrvaf/BdAnR/AC0JspkTWqxI
	vJn5DYNToWzb0XCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=aIo2gpMi;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="HqSG/+wb"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227785; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2l9K/Cwg+eaoxbeySu3pYQn/eiS8yel3WrFXGPKQwqs=;
	b=aIo2gpMiT+gxp6uIC15i7MvR2IGYmpduy/WRsF3gjOOLiExNASDSxEaLFl7QQbngVarT8q
	mQOe8l7g5tOuz+z/Q8p5IKlKsTc9391MHcmK1dqK22eXvmsRCEOIQJIWeZt3DZZ+DM5Oe9
	M5U75CYYWeLetcmitL3iSVLNVGWlDiI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227785;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2l9K/Cwg+eaoxbeySu3pYQn/eiS8yel3WrFXGPKQwqs=;
	b=HqSG/+wbYgXO9x2B3I1CaA8K1XXz4TVY4RgypZ+lqywUpDBrvaf/BdAnR/AC0JspkTWqxI
	vJn5DYNToWzb0XCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D2D2A1348F;
	Wed,  2 Dec 2026 16:09:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2PPwKchCEGvtSwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:09:44 +0000
Date: Wed, 02 Dec 2026 17:09:44 +0100
Message-ID: <87a4mnwto7.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: Fix shortname truncation warning
In-Reply-To: <20261202083916.3399-1-sreekuttan2156239@gmail.com>
References: <20261202083916.3399-1-sreekuttan2156239@gmail.com>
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
X-Rspamd-Queue-Id: 2ED5C33683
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 02 Dec 2026 09:39:16 +0100,
Sreeraj S Kurup wrote:
> 
> The shortname truncation check uses '>' instead of '>='.
> As a result, the warning is skipped when the source string
> length exactly matches the destination buffer size.
> 
> Use '>=' to correctly detect this truncation case.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
