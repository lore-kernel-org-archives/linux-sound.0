Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734808;
	b=lngjESPRlQQFaPMdFZ2En53hJZih/u16Qt8KGT95VbKdDXcbJIJfclqwKyCofz151cyo
	 zoRoeuS5detCGGb21qc0ITcTLnaWCJSpSrkBub1lX3en3AovRccs6E/ZQCl7X+KqhGqYE
	 zih0fKbuan6Gmzj25nFZ3AfllpVUZolKusuNxv+ZjbaOZQB6DbTZc6ne1ZUmn9b1AN8qg
	 Qqr7thd3qaSDsI1ZakPG9b0tVPJXDD9bArljeWXquPZRP202feIE2HG+wFzXiCoWsJA+k
	 Ix1zMD/1kskYOVDM5x0HizmxfQ2VHfUiLA4Cn9Sozzw6vWpbKVRI4rDQr7SnhyLbrdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=T3SSoHEsaPPGIBlLdnC3fyX8DeQdqACtLGoJkMtE+628i/SHzaVsBBK2844Uj+/63lOr
	 wao5pTAQjIxLJ+agQ8lbZOVnWr9rSQT6DuF5mSB4cF4tSRFzZmenTYrFQ9p6j7zgLB85L
	 SM2sZMl8pWZpYG5JmyeJgnSoluE3M8haeJsMDCyyh59IsclUAxkstO2LK8UtNRa5agd0I
	 pdOLH2fYa2Qx0LnkNi3CnRG7pfbZCIfMK7auGiXyMZJnI9qqws6uQIsNZCniJuNEw7Msw
	 GVivmhjqPWgwnIkgLa7com6kTsxcGEFZQQy/q999n87dl560ICdLkDpzK+TIaiW7Z1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhka+12P;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6A6606A339
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6A6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhka+12P
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so967449eec.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 05:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734808; x=1797339608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Mhka+12PLz2wvWTpS5HadoqrIaHv+So/mNsv/GhYJRgXRwgDMGrIUT2UJfaE4Zpss6
         mciCijt1xMahbJCpxnkeagH+tx5bXilkVMrH3JYsWLy+EgoAN+vOzcc9Nz/I2gv7ur6q
         1hOKvvaLEhGlv+4EN/lnM2dp+eBUNYe+/t6CYEKiT5IPChxXSoNbElBJuHIV92OWalPn
         rKqINzBAKbbe2HKfHYjh7XWEBDpj9GTYUBxjOaiUGMswBB3b0hrBEZPNuDjwVisnlmwC
         4Vabu3jFIniu2dLoBZdg7Tw8JU+kdSsjIHWFSREE5GOkMaxEB5x3NmtIiIj+6Ol3NCMO
         x5bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734808; x=1797339608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=wcUQLLKXpWcGa/Eg+zuKCbcEDKx6/gIE5GBpJpvwQen02OosoqRgwvvOLL0B4fdWFQ
         yIvmt5zMLqTTIbQQJI41o0h3l0WssJ6YyPbj2GDxDVdG9W03tKfrHizVyJWSTO4M+i96
         7fc59CrtSzHjttrmLKyK96llx7E5gga1jUtslLgxSdGL73T7ZwdPA2og7FoLdK8GWsuq
         LfrgbgqqfgltKsU/pkbo6sauwfpk/v/MVDSsQv6bAqKqDDHu9tFF9M1tIotXQb+tt17t
         wjui9dGSkv8cQUEJsYw44QsqkCcdpd0wlF3iE1+BJEPOOXB1i0yaL+B9FbSZ+pqEjBBO
         G2Gw==
X-Forwarded-Encrypted: i=1; AL+hErEX4ie5ybL5GUM4XPm4fMqUxoHajZY5NLwcHR601lxjPjLWTyijhlsa/ISfmbrWSkTqAzTvSVMlT1uplw==@vger.kernel.org
X-Gm-Message-State: AB4q+uETiYWQ1x+aZpOeDhT6pBDt47Q/FGpv1GsGelqL11fBBi9SMO31
	QqoXsmLzpUjhmFr0tlFkLl+vQ5O2JhbxmivkohU30qm2Mxuy0KzWXQSY
X-Gm-Gg: AZFdTZcXxBfsnolNRY7EEhFPaNSHJ2oUbzVRmFh7Q789rV1s9DEGFT+xXBntG1dSPDj
	OV9RBtEaVybcJP+yUrYS+r+VYJCjcC6GiF/f1LAUCA9HulicrxlGRNrj+QohfS2w4dH0ftUJPaI
	zpc7ClQX1B0F6k3btWXoGqD9gUi0ibAGEgCGK36IMlMamQiBdGOcecpScgS5ahuz5HfEynNpvPH
	ol49fjrGh2gmPL+80hofpQT9+lT9xsMnBkyG57FTdx1SAGH/1EeOTlIU2AD4p35kOLqZkcefYYB
	pb/gxKY+E/1jtrslohKIf9/9gm7bMaRwl8bFTjYRNjlWjmsxDZvV903EH190PCaxE4Qfjsxsaos
	PMo93um2j3atPHKkqeiI6pFDIpjIpTGo4Eam0FfLC2+K6WDz0N2jfdxD4OtKtG7crgnZnj38e1t
	xokSXUkw9JijNp0Wgrt1c6z1+vQWUxovofruPo+yT7SVw3SCVvsfRzP8rw4D9EgBrNOlrgIdsdr
	o2FfqciZFk8XCca0/qUKg8Ay3iiCWixCxC7QPwPBMwWYfRNrIyIciNB8KLoYU8JPUjGZl/ddZ3n
	alrlgztLZDAlV2nTK6LjQibO8/Mmq7pCvimggrWwN/QyQNkSwFuG
X-Received: by 2002:a05:693c:87d0:20b0:36a:79cd:12df with SMTP id 5a478bee46e88-389abd73f7amr2510427eec.9.1796734806141;
        Tue, 08 Dec 2026 05:00:06 -0800 (PST)
Received: from localhost.localdomain ([103.178.205.185])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm50778531eec.9.2026.12.08.05.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:00:05 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH v2] ALSA: hda: Reset jack_detect on failure
Date: Tue,  8 Dec 2026 12:59:41 +0000
Message-ID: <20261208125941.2657-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87tskpqxdr.wl-tiwai@suse.de>
References: <87tskpqxdr.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
