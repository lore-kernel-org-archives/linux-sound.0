Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650260;
	b=guKPnFw8e85oiJJ8FfBi0xDNSM2+oLoFdXi9x0Ade0wI5ez/mLE1tfpPOvvWEkqPBB6x
	 rTSPwb3U30JTRiwAg2W6wDwQ6KypXutM7wpkXuOx3JTriZPiV4Y1VIzzO8W9G6vgoUNLK
	 N+q7Pv19xWFrSlHKOzSfCAjplMlSi1vLeWdxBQNMw58koMa3g8PSMgJhgWfoLt01e0kvb
	 8zRpCdEgXgPRVndhVLUSg5uFnk8J44eBexhO0rkWJaXB7/Vfgi+svKt3WZnub+A4OR6YV
	 ljViEihbheCqH+dLJfUpukmIB0GSyN2VR0bfCkEe+Lvc9emSkfhJLmYXDAhYzUBfH5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
	b=hu/KxOP3+Pa0Z0jjVU/dPqNMv1GpwEquUuzT0+okqSlVQxNykeEmcP+L97YU0DlbtSk0
	 nPj1I1KV+Wh32iguXD0WA/I4McSSotR0JLNoO9crlHsqWB5r+Ob1qJYx8O5SBzefcDa30
	 UNTmk478rbO2EEg3psxnO4m95HizyHyMn6tL+VeEVP85Ya6iloXAE7d7GvOHto/m2d439
	 7b/Fz7ksr1aR378r8vCBLvQdmfmxQZZQdVx3dpct5evKfVB9n0nxcimpTFNNbqy9pHops
	 rT6msl689rSmv58GA+qV/r7R2bconabvAr9P5mhKs7/mma/aKVV8dvdbw3wUaEmOnXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4DRrzo3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CBE606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 17:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4DRrzo3
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68253fd6136so2308955d50.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650258; cv=none;
        d=google.com; s=arc-20260327;
        b=AlKr8g3pAayqKPtPypsQf+UyZxlQ7Jq5G9UYwLHOV95iJ2OKg0q8cbBS74I8vYgtdo
         UCQnWvrgT+9rkm7mXCZTiTbrQdA4ZoDGfn1eVE++axNfJfk9ldOzxIqZqrG9+IrM6c82
         evM8Y3Q9RcfM17NN+GT/+Cu2B1LXv+3HhISSW6M1tshG1CHyXLh6lR+apHH2lYY/vwGj
         fM7hRXDN+HXjkgldcqbtMwf4EIKowWqqo2YAPbLJPxzFK6L35NSURrporRKYp9As7wDk
         KSwyb1FJF2EPukrQZZmeaviu9l4ObxMh3pZxZ0eBkegLFkCm/ZSxxzdQHCNAdUEh5r1x
         DjOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
        fh=u8e7/+bvqpogc61+SOW6v10G0oSoXfeKGxLeisl5Gks=;
        b=aj1ZSX+22H+h/sZxeuMIbFjqPVAGP/Qb4nuwnJplHk535HKZM60rwlKMICLuCw9f57
         ag9M23vmZFz9otrcH8yVc3wDz8NE+QrXBjX8FaOHh2GeWipjlXNKWytsPif+DGhN7+wk
         RrM/uay6oe9MfqPvATGVfIMIMw35XMVUtjda7pttf7TAB49CDWMIhOU0B7I0IreTFGA6
         v9qun8H3BaLReuP1rf4AFGTBURHiWXmingLw87HL/o33dpPA0cDTV60Slkj/GGdPIFM6
         3F2X4iiPaKNgR3e/pI3xeXZPvecwWXoiGMrFQ3Vb1t05F5BiPtuT9FxKZkS/2KzjJaHV
         7AJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650258; x=1799255058; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
        b=r4DRrzo3DKDFzuyo0DsH//dcdUG3DfzJnNHhWFTSwaYLN/iwYzhd4szg4luHo3KIOU
         WJ2kJQ5UuYGPDL0z+zzSzl4paDA0843cSF/sKNen3cLGL7l5TQ0zedaYRjjt0MptQjN2
         r7DBdEWSVg1n8BdLWtiKdVdzD97hTw7o7Uo4JcWMkC/Mu1P184lU+BOmsknJryhG+Vb4
         G80tbRFchbFBTmY8JlP2OCBUWHNzbgHuUnfn7TeUpDm5LhQFjZggnH+IOF+BBkM09tHT
         Hg8rYrgf73lNoIgJ8kQKr4qCj1dzoisHEZQ55nDwY/gtqnEmW3kHySLwCB4UGrAlaq9S
         TuWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650258; x=1799255058;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
        b=w2rOsLjfwUsT+WKoYlWNUpwNdvXdLycskSfeRVFYyMLRaLHxkY08VS0zOWKBxqXG7/
         9i7K/4P5eqaGZI6z/u2BHpla5HTP1DVaMLTZEKYF2YmSl8fVWww5Z7G7v9f8lEiInMDj
         AJPMj4NA2ziaBBQlHpajYUeNlqegS+Sa2zL0nKU9oH2oz+PGrLuMaN6mVUPfjlPlhoSW
         RkbjxIr6q+zLn19leSctNQn+Olegdr6wtLS2s8KvC317K1LxjhIpFAafJdbzpfIJsJCD
         hSil4k7rT8e+cxBKtRPQG1csGYVJNx47h3G4w3/AaVqFgMOfIoHCXuPqUaaINhaHwpF+
         RQMQ==
X-Gm-Message-State: AB4q+uHQZJ8cYBlnFFCbfXlAw9HqBuRFnnqpxpEKKdQwNgJniKfOWkYG
	3c0IWC8t9olPW8FWmFGOh5z4YQMk8xT6SjKsbUuX6M1u1Z07t3dyvdo+mWxL4VyD6LZYkKiYdTv
	UMFOAcnTISfMxaeKy3UzVB7gRzLFFuRM=
X-Gm-Gg: AZFdTZf9691jv66kCNwPiXK27JQ6/Cg6DQE/mUs2Hz+N2SQ6mKKSrD4R2X1jytXXA1c
	Vrr11tyY9Ja6UWGbopkL8ncr4YlQR7xbBkxu9Xk9nISXZBw9L6e8hsvCg8o9Ge/dEHmQxHYdKLz
	D0zQIkcnv1DYNn+Z83kmA6zlxEgdMkIP1rihsIA7YmIXGSPmr4wJHYm61PMl5yxGDrGIA+DF+Ws
	yNtyw/sWR7Q6RE5ZaG6j70758qrvCu3oHrxpVsDIppFuRy28dGaqhQS3id2m8QAxHewJ+G/WeOr
	k/BRNybbj9pIsrMbE/tkauzI16ctnh1He4sccKiLQLtIzFBR2DHFKbNNUOw0efM1YzARxEZNRNV
	limMaI72AVcp6WahX38swrDYNiIiQ9raEKlZrZLRNZiD596fCbGY3R2atvg==
X-Received: by 2002:a05:690e:11c3:b0:681:f878:5c1e with SMTP id
 956f58d0204a3-6820eb7d3fbmr6482763d50.77.1798650258350; Wed, 30 Dec 2026
 09:04:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 09:04:17 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Wed, 30 Dec 2026 09:04:17 -0800
X-Gm-Features: Aa3M54rHinhoFqrFZSNA7uOft9WSRbe9IFkeDQqDRQKkRYy2SGR2EbxUituJBNA
Message-ID: <CAGutVTOu+eLrzYbnUBkqb05-C5YL-QV75OOy27p42k91YrKSPg@mail.gmail.com>
Subject: [PATCH] ASoC: codecs: lpass-va-macro: add SM8750 compatible
To: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, 
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SM8750 describes the VA macro with:

  compatible = "qcom,sm8750-lpass-va-macro",
               "qcom,sm8550-lpass-va-macro";

When snd-soc-lpass-va-macro is built as a module, udev matches only the
first compatible in the modalias string, so the driver is never autoloaded
and the sound card remains deferred with "VA Capture: codec dai not found".

Add the SM8750 compatible entry pointing to sm8550_va_data so modalias
autoloading binds the driver automatically on SM8750 platforms.

Tested on Xiaomi Pad 8 Pro (SM8750 / piano) with Linux 7.3.11 and
PipeWire/WirePlumber.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
 sound/soc/codecs/lpass-va-macro.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/lpass-va-macro.c
b/sound/soc/codecs/lpass-va-macro.c
index ee279a21a..c6b4716d0 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2247,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,sm8750-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
-- 
2.53.0
