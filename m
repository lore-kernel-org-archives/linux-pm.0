Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895889;
	b=BEsF/6En6qVcjY0AC3hsj1MWDOvAWYXXv19qnpdzogI0Y/NtU+FW+yyBZafBJBfvyQZY
	 iQE/hskPKjwxpyKY6ya3Asa8xi2IgIjNn7/OqLZ7iRSfZmJkzg6DrSdDCCjv2qsX9Z6S6
	 wDrNxVJfQ7snuK9K79sp4mVW/UOAsBecyrLR5oTFQfVIZx6hDWQoJpzqQqp4EwaEESTxb
	 IX1hlfGpJEyXiq7Mjt9l0Z75we8pLP+vGCkf8RiQsESdJGZspuDJL5bS4f6UQVPWK7RsW
	 YS4IVTdmDm2gUBTaQugUAthhFxa5GFnX2NUHR54CAhvHP9+Ch+9tuNAMq2B/6b7rKXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
	b=nUHT7gbcYznGywRXRxPhN20jgpiTI9GF6YihkoBNEfvWi3j6mNanEdtora0+i5NzpP3P
	 +Mo7l+pptfUBYBk+4t9kHLA+c06UKV95VaFw2FjOm3pLbLgrHaip4EFhlmikZ3GsQ3KRC
	 hkZ8drsC+mJywS9Nno/JtiP3X9WQUssX0pwfCNaEvbM/Twf3ZvkTX/TOJpphxVoycGF5b
	 GR7hhe2UoF2Sr1MdPKnadlnxNDAgMzKdnL1c4l5nzlBXC+nL0S073VoGv314dFd6Zfrr2
	 3lKgGOMd4R9uf2d4zuvtTW4Wtduk0YLzkbnG1LHr56wkg8EFnqihWGOj/PDKyGdkDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXfUIg0o;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71245606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71245606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXfUIg0o
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so12481697c88.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895889; x=1799500689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
        b=HXfUIg0o+nTLKy3XOjIkXY67hLiOVqjxZkrn4YJj73TIN6ofKhgQMs68RxJKl+Ck/k
         i3zdXksPyikP6WChZAFyxF3GqRHc8tIn4tDVoqhi8PFwn0g9NGAf0YKzgsBIR4c8R+m2
         620hBmZYLFqw5nikXmjUqZXtAyWhvY7BZkGGrrF9NrG0iWclFMy/bKt9sifT+wQ+ASMB
         pHKGg+kNZHJC3BSovIf/0keG8ZWATU3Tpv1iRjBxsujil8m5fYJkLFW7guzyOOJPU8nU
         A7laf8OFUcCAAGzFeGRmE8TVOWNPB0bvFWCfsAewRaeoKnxzxEohXVqT5IUlv4IIKhpc
         yVKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895889; x=1799500689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bop1488+IBFprHBgPR5D2PShgLp0gnvePtZMoKtj9XM=;
        b=eWdqqUotUhzxBNqsxUxWhDI/ZjnqACw+E+MNFyrHOH7R24PcdoF7dHBZjkflJraUIk
         NJF82/5FHid+rET5ijt286dXJLwY+QTxCCflCO4i7dLFLyBDHjljZhkT4oOmJN/6Bpen
         QwJl7yBcdISeSVT+HRQMdM21nZ4gV1X56lqJO0uiVG2oN9jtVDdvNLJKCh1IA22RDcCf
         cIRuzs3oxXpSTRdV3fGOS3P1iOtkgjlggOV30FehK1BtVZNtBJu0yiQ6Y3dXPae/MFZX
         KA/fgt07mZ920TpzQTloU24w2XT825l7B6f1r55o5b64PL+EOKeF4gAvmbA2IyFYT84k
         1gYA==
X-Forwarded-Encrypted: i=1; AL+hErHeX+nUhrX8H07IFgx06BgVmBuKi/JxlUpckTTkOQ0kj+tqJaN5+iPqgCOn7MU+h8na9yREhJGIAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHqjAtzN5C3rPkt12IyyiBX0zG5q/il8yz3aSfGwULAjjWndIe
	Je10wS/J01p7HWEkvJM30FkURJS5zYN4RNJXpB0/ecrc/VY6v2Rzk7Gr
X-Gm-Gg: AZFdTZdDyU7p6R/xeOfKP8F8tGdRQrHBbnzYksjRJH8r+16sHr+rT4n6dabZtPE44ZM
	WwaIxAN0I8FtiRiPhADiaBSMRbuRfxwM0qrjjodpggHOGTFOJ2toyRFrA0VmKWnGG2oMoXk+Pkr
	iZigThzCpY24IBvkEV96oP2ApUVqnJr+XlBJO9Lqh91B8+wLahZ7KeG35+xOdmCy/gkZmDm9hPL
	TpGAZw0TPdYnJmEdfWXkK3yQ82FDmfugYorEvyPdBeEyge7Be4CFh5atoCjJIsOZzShGtN7CRLm
	uXPnpBlh8vw6W/uLLahe7gngjY/pXb9IGOC2kdZ8UchcrwHhz/aaYSi9O9YqetCYtZYhm6GYuPA
	hU3F3Ydel4Yr4vFH8nIDewPjB7BF4zGEtekVDU3IucrTimEV3sWVg8NJauABpxtNOMeUSONSFOA
	fwK5t4oO5xHTZxx2NkuefyEIgtj+nwbOC+/KzxqU+iu8Hh6NQBQ4Yr2+MOHYE1UPaoGyru/ucYO
	MvuZmCsPIKkxjPrQMQKuGxHNmC89CklyZWbXjWrE0ll8Im9sihCbX+1RWOlpPoel0/0+eWVedaU
	hQcfmrkSXMf8QAuL9yGbAKVIhJgr+6giwzG5tWEe3J5l7rhccMQ/Q07gvs1xr+wneBZ+IibG2dP
	1nBlGGD0zOWFEaQT9
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1c9ae45a2a2mr34185379c88.0.1798895888544;
        Sat, 02 Jan 2027 05:18:08 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:08 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: power: supply: bq25890: Add Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:56 +0530
Message-ID: <20270102131748.84a0a227c820fb94@lapis-mainline>
In-Reply-To: <20270102131748.ced79cbb9093a02e@lapis-mainline>
References: <20270102131748.ced79cbb9093a02e@lapis-mainline>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Silergy SY6975 is a single-cell charger with the register map of the
TI BQ25890. It reports a part number of its own, so add a compatible for it
with ti,bq25890 as the fallback.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/power/supply/bq25890.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/bq25890.yaml b/Documentation/devicetree/bindings/power/supply/bq25890.yaml
index 0ad302ab2bcc..46ce05d17dc2 100644
--- a/Documentation/devicetree/bindings/power/supply/bq25890.yaml
+++ b/Documentation/devicetree/bindings/power/supply/bq25890.yaml
@@ -20,6 +20,7 @@ properties:
           - ti,bq25890
       - items:
           - enum:
+              - silergy,sy6975
               - ti,bq25892
               - ti,bq25895
               - ti,bq25896
-- 
2.98.0

