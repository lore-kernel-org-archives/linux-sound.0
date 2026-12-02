Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226880;
	b=4tKkIZtqSmPjz7SwND6pO1bBB2WSX8yVgC6ZsjiImf4F4UQ3J5QqvHYghM4wDwHTtUeF
	 Zl8PBMNuwPD45Kk41yOqoAExgcFz3XsSQ3ALMRO4VGZyLxzsp+L3jJQKCVvuggKg+k0uD
	 Kcaek/+mKu+5e5+LpIh45Ec39p8ut0tYzxVKao5Jb9zFKzua09yVsEvPItf8fJPkpHVOM
	 QzrJDjxTffVWm1afcCUTLMlYxgDWXBIaQ4s8/CIl+GbsxPHThU8ijXNq5aV582Tjt7lWp
	 zxcF9hxVRdXiK7dlSYVAv/ZDptjYaMe/30JbpLXIgx9RbQ83L2IfZUawcEn+AkJ805g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226880;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=3BUDoFIzmQkE4iDmxwWSig1Mt5uM4Isi/G9FQYMavrM=;
	b=pbt6wzR8IFqnpki3UyP1PmyDiu1KCcXQNoL86A2N+zfPK7qsUsh1J/ApgBGPHFyT8Hxq
	 w1QmrneILZ6/odHMz+qtp+26wr+Xwu4Kt32KNlwYaKCGhoN5CbmPXhVrju+EqPhhv68AV
	 VGm/PUEvACB4GACtfMhlc3/yLJaWxtUCHmiJj5lKXyihkziIcbGGjXeDl2WP2l/xIGH8r
	 wP5bzl0IR/tU8tR1lWRvKSmtOI4kuMkAIBosuZcbyxm0F0dtASponRjrgU2SnzbFCjBCs
	 LH+lMdsePqyQU5AaRrtwB2G4kJ7Uw/Mkodzj2zEIMmF9PEzSliJqh6LLmm6b4sP6BSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Fc9rw+Yu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0EC5Tzn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Fc9rw+Yu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0EC5Tzn;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E42B606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E42B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Fc9rw+Yu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0EC5Tzn;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Fc9rw+Yu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C0EC5Tzn
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7163B1FAA4;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3BUDoFIzmQkE4iDmxwWSig1Mt5uM4Isi/G9FQYMavrM=;
	b=Fc9rw+YuUDB5Gbhq2aLHTj6fDvWhxsmQhbESPSXr9DCbx88a79TnAEtS8RBSNPgJuEkmtk
	IafuWhtmS1HR6NWKqSKiR4PEMVLqNJx1TQL3WP31FpV4KSmH9nwdFfq0nQ2TGO/sTB+Dm+
	q+untrxaNMfYmUK91lqrma4wCkumUi4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3BUDoFIzmQkE4iDmxwWSig1Mt5uM4Isi/G9FQYMavrM=;
	b=C0EC5TznytR7nLQczPkNoYAOPJVsqZ0i/KcUfJCLDOUnycb/lBYpgjrV9gcmBeygnR+WdF
	6+bw6jYXHTY6ZEAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3BUDoFIzmQkE4iDmxwWSig1Mt5uM4Isi/G9FQYMavrM=;
	b=Fc9rw+YuUDB5Gbhq2aLHTj6fDvWhxsmQhbESPSXr9DCbx88a79TnAEtS8RBSNPgJuEkmtk
	IafuWhtmS1HR6NWKqSKiR4PEMVLqNJx1TQL3WP31FpV4KSmH9nwdFfq0nQ2TGO/sTB+Dm+
	q+untrxaNMfYmUK91lqrma4wCkumUi4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3BUDoFIzmQkE4iDmxwWSig1Mt5uM4Isi/G9FQYMavrM=;
	b=C0EC5TznytR7nLQczPkNoYAOPJVsqZ0i/KcUfJCLDOUnycb/lBYpgjrV9gcmBeygnR+WdF
	6+bw6jYXHTY6ZEAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 031BA1348F;
	Wed,  2 Dec 2026 15:54:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LYgoMT0/EGvqOwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:54:37 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH 0/4] ALSA: pcm: Workarounds for OSS mmap issues
Date: Wed,  2 Dec 2026 16:54:25 +0100
Message-ID: <20261202155431.720872-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

Here is another patch set for attemping to paper over the issues with
OSS mmap.  I put the link to Ahmed's patch set in Link tag for
pointing to the actual issues.

Ahmed, could you check whether this can cover enough for you?


thanks,

Takashi

===

Takashi Iwai (4):
  ALSA: pcm: Avoid forcibly changing to OPEN state at hw_params errors
  ALSA: pcm: Reject hw_params with buffer size changes while mmapped
  ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
  ALSA: pcm: Don't reallocate for the same sized buffers

 sound/core/pcm_memory.c |  8 ++++++++
 sound/core/pcm_native.c | 17 +++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

-- 
2.53.0

