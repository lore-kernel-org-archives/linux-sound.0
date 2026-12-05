Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481112;
	b=bJPsRTE8jr4v/lZ4NXlU+TjtP+NPhmoW6cmJsEm9aQfExHeuv19+EwpFJx11PLBf3M7f
	 3ZzsnPQwoJDowwif4wsciEuSeh2UlS8CK5HaU3kEQD2SfKccgvA8pk20KS8zra1VH9/9h
	 DFEwWVGV3tCHxnbgeI2K8PlnPXS4fyTr0gTXQipjtrBjObfJNYGY7T4t9hWvHWbB7I2m0
	 q7KIJaSe8q7ooW3GuTAwQCDWqR7a9CRtZtpPKuu1mdjLfwQCa4BW3C/s0pfVMeDOHuwy1
	 Nj4S9f/7CltKuTFwR4V7RqbTfdK3pVh02D6sFYz2RPdCwP4xtH1k052ih240b1kiRdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ycdBhSPkVTofXR0m/Fp1OsWIEmBdOngQDiQa4Rv7Il0=;
	b=EKuVXbPKN3H+A2xHrgVmu1kJRoCOGinsNKNnSv2ntFfwvsIzyuEc8tXIvJgOS6F8wiOk
	 GWV+z18ehF6rcXfklLqOpF0N/NQaPq7kys3ADZp4WixvwtVh9NcypG4Yvkj+ydGEZ3nqF
	 TyvsttB8F89VYP5Nmy9Yu48T3yfAcSRMixFPkCfiR1EX9q3U9uD1ZZeHWQ6XPwYgc0lkq
	 I4A9QcoygK5p9UhZ87XB9LinUFeMfm16wCe5u/hYwjOZhsC3AZJCwhwr1njPBF9B+MHPP
	 ZvqUbbqOHMOwYliNWs/T72gSBR+t46wMBLv/wPaNiM8/pe1BOwG2PXvmenT4ma72sUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxe8RnTJ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C29B606A322
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 14:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C29B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxe8RnTJ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so2803637c88.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 06:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481111; x=1797085911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdBhSPkVTofXR0m/Fp1OsWIEmBdOngQDiQa4Rv7Il0=;
        b=sxe8RnTJhPPDKA3OxhOLgi0464iHQWuUODKHo663UYeP3oH+nfbd0/1p/RKgK4a7qG
         XFRFeY6bVoSKWLTxxjX2iWH3GG+YIji28Ej/ng+kE4qHeiKj62/3Qg1m0y18DdsOB0fw
         X3QwsiTWVcFJTb8ABhJ72tNtSlK14Zupq44H3zTGR0EkSXQHkCLi7jRdQBE9IkGvgPJ/
         a9/Swtf3gTHZ6wbaIZ70NiQUJmbCzV0fQgoR1DAIJHbJYkJc7OZyGlYzVSu9xZtudZBV
         xL6BC9GZxkYKYsis+RjQ/w35PVEh+AJqoFlRuoh3shE9TsOx2j7hExkA6PoLut2Go0SN
         4W5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481111; x=1797085911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdBhSPkVTofXR0m/Fp1OsWIEmBdOngQDiQa4Rv7Il0=;
        b=YIebC8KOwyL+lCkA4sL4WAF8uw1JTrmGwRfvocmjDOj2R9HDHQGk9YH8dBLypgAFCZ
         0wiZNI8oMkfsXcJA0QZ7nvAg2Ysoncm5K43V2VUxG7KQhLvlbyGBUBu0ycp91ai9IoDn
         fDt8tyeIqZaLjX3nPt9L5qbiAhR6Et4AeBVGFYxHa7reifoyYmGbLOFou5o4vKKsGBVt
         gRi/xSSEocti0KTxEb+LjVi0rR2ypNJp/M7GFc5COQoeDzAJJ/QTRIQPqbQn8N3lGzyp
         08XFDA+ycTnJB5ZsMegtNrJ4XlZnEmigLoZA03dtNQlioA6aPjPurlXUL3NlLOFRvCMi
         wcmg==
X-Gm-Message-State: APuU4Z+s4JdWVNeUBml0vtluPvVTLorImJibhAm+lOrxlD+RoF+k3JkK
	HvROaiYbH8gNaLzJGXTydDQYN/nlu7CkZRr+YqZIjpg4/hzJ43fvoaag
X-Gm-Gg: AZFdTZdcYAkrJyiq/2TufsVnv7JVrngDESM8tHsyBB0JmbUUHJnh5+vFwlKRGTh9RLy
	qqRaT6iK3KLYTeggq9T/Phun7kxM7bfUnfrQVLmmmTlmT7fC69nByDkjGCgQJLYje++FR8QjsFJ
	EY3Gsmdy6q8BDaRcuTaJv2upF1xI/FvVIslUJOKEstuAsPj2pcuZ6WVs3JdlXT6j2l4TdyA1tec
	Csz5EQKbaALjDQicZQY7xQVop9Q06Xj7BPyjhqsobXgYawzqLy1jQJGRvTchftA2VtwnGEYFdxA
	+rUvFQOMwSf+CWBHynvReOu0hF0zF7IXPP07QrCrGGe7T58FcGlPGxuAkIL7nIMeqXoqcLq5/iQ
	XVwkkTqBnxH26GHz82Wlo0xUF1yg9FIfqNI6z1QKHttbfPvh6eViKSMbrEs2xiqcaKL6AHF+1u4
	85bg8oM4snPGnLydtM1z+Xk7mQXSOXJs/EHeqrRD7YCcM1pk9eC2gqY6mg7LmrOHFGDfS15yZFy
	DUgKH1R6yH2k/WVjkkf5RalBDzdhg9iOFmeXdV5pxtPqnY3WocrXy4pibmRzv4OCXdBuo13Sosf
	d6SHh9SAi2vNlItB9K6de0wB1CJfxvZTKN6VgtwBg7fEAwRZ9eQ=
X-Received: by 2002:a05:701b:204e:20b0:1b5:7329:90a8 with SMTP id a92af1059eb24-1b5d726eb2emr4915520c88.38.1796481110568;
        Sat, 05 Dec 2026 06:31:50 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm16864809c88.6.2026.12.05.06.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:31:50 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: intel: Validate master count before creating link mask
Date: Sat,  5 Dec 2026 14:31:13 +0000
Message-ID: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The driver uses GENMASK(count - 1, 0) to create the link
mask from the mipi-sdw-master-count ACPI property.

However, the count is checked only after GENMASK() is called.
If firmware reports a count of zero, the unsigned subtraction
count - 1 underflows. If the count exceeds
SDW_INTEL_MAX_LINKS, an invalid link mask may be generated.

Validate that the count is non-zero and does not exceed
SDW_INTEL_MAX_LINKS before creating the link mask.

Return -EINVAL if the count is invalid.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/intel-sdw-acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/hda/core/intel-sdw-acpi.c b/sound/hda/core/intel-sdw-acpi.c
index d3511135f7d3..4d6bfc5e25de 100644
--- a/sound/hda/core/intel-sdw-acpi.c
+++ b/sound/hda/core/intel-sdw-acpi.c
@@ -90,6 +90,13 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 				ret);
 			return ret;
 		}
+
+		/* Check count before constructing the link mask */
+		if (!count || count > SDW_INTEL_MAX_LINKS) {
+			dev_err(&adev->dev, "Invalid link count: %u\n",
+				count);
+			return -EINVAL;
+		}
 		list = GENMASK(count - 1, 0);
 	} else {
 		list = tmp;
-- 
2.55.0

