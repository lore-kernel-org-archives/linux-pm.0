Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754999;
	b=aS1kyuxJvPqtGXZNk4qKGKjefziXQYtxkSD+wtZhSZCPqNwu10W/ccXkStxRQnwzweHo
	 JFeq5MJUoAGdOuF9sMfEwYbkG4YwNLyc9v7YsdWzjXesw7upWK8pJeNI7S9baizU7Zd2N
	 dm+djdLrEQIPZIN3k+WEGqjEdgeQMcGOs/PrbM1io4uIyBv0piJ5RPwxAQ3VCb8gGMV7p
	 RxAwnGNTlzTOS2B/MOMK27CyQ+5UG8UPTZAAS9JFXrPkwCpa+Rk+KU0Jz/FsqRyGAiiKt
	 FaAAFV7olmffhQsAR6r4skhUDfyjj3rP3cLKpYJpIRskq2i10QSSPewqUohZp/jFSDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
	b=Ae4wuVoF26839AqarM/gMr/p4IOn2ItbieicUn/238nj1XRX7aH2r3b+XnMhgiHbeCz+
	 Y2QLFbIo53rat9IYnc7utR9MziK5VAMlWiPG8EoImQ2RlLn6jc8ZuKx2l5IUVFkVRHaA7
	 o0kLVrVXTYDTVkGakyjTpkeHJtDdqdwMHiwa3Q2HmogxGL5rrlVMY+UYd6YrUS6B/Frg+
	 S1EQIxw7roDxSQCE1ZeElDAivGR2SgeJc0wtq43n4nXtYldloj3VOB4nQOYfubEnuEZQn
	 YcEsI5gF3VqIOBBd0TIi0aCcZjObeMqTwHk6Kuvrm09tZPp1lq4anHeqova4w672Ynw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=QvvBmfOD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB48F606A334
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 18:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB48F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=QvvBmfOD
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d30c054dfso856061cf.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 10:36:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754998; cv=none;
        d=google.com; s=arc-20260327;
        b=KONbG0nrjxLiD9lvFppHqe0kQA8m1QJGa1uTbXyQmdzcphF8WKhXj23hG8OODqZqgj
         yIwQCSAwJOrYxApIwHB0kZbuXro9DmEW/wGlvT7tKgmS7pEjBM5KJYrxBdbtThs7/P5N
         /XMw9gBzD2+njP0RbFYtu8K0D/evjFU3n25SAny07GPZYS3ccvLuq+WWmDA6IvELFdAw
         i/6ApXFRBW4rZ6ArWmLbLK4KReMvOz5SnTaB2imzXA3yytpmOMsFgHmcsznx0zBJbGx1
         /9h9uzgTvuuDCG2aRQ1rT84NzIYkq0TmRL+qOdZPnygm5Wm6DGljNQBTmWnIiZm1/VoJ
         7YIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
        fh=S+9ojlBZfkvf0l+OJX2pB9dDDizpZkXszqQm83bLXwE=;
        b=E5ioUZaWyvFiEOpwkpSejrobEvTPo0XDaGy+aBj82o1k6BLsKLZLrwrgy9iJHqcCKN
         akZiPaJqEQCLs4CqQiWoCGoyfJj3D4Fm8S9xVgypK4R30ZGSWC9sYZLFaNW35yXUBG5z
         5WvUMwaIvNB9Xrs0UxGcpcoVzYBSQffjw7wU4BBP4mI5xDu+UM/08P/8H9GsmsE9/O6j
         9izVzUjZyBIAHXbZDJzRUChnqxK/LaWGjAwVBoGI6rkJiWu/Jvxi9pIoyWaExG6HhEdY
         YpYPzbw8ke1KL+negX6CgYKvw51BrirUqhAAcC0KRqQdKQ38cCuenE2bSHJpUX5rLc3W
         CtwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796754998; x=1797359798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
        b=QvvBmfODnjDyC8veq7qAHfRdJtd/Wd+/2Iv1Y9VjtpcwfxMwL3VQnL6jDNlvdzptKc
         7YhE9iFNxxMXaWC4jRVFyBn40NluiTByEQi0ISk0qvGsjh2ID6UtA2ks9v1+s/oGQGkG
         ogW4QKofTx9fzzMOEoo+J4c2xRyRlFJR+NQS4Agu73XZFq4ncxYgH4CY7yUCevo7XCga
         zS/AA0+2bs8PuMH1SpXlwU2DGHpIbftyGgabpLifLtgAg7UN0g/1VENHBOOyplEHlVdV
         TQCrDeDZ71oBh1H1SJxMxvbhweAgAt/KsW5URWoFYShc/4RvBA4lEXL+i/eB7pQXeVs4
         Cp1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754998; x=1797359798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ee4gxaSBB+IalC2ei6UdDN8Mk9I+OSsCK4+Ka0vNUsg=;
        b=C0pomUq95JSn0G/h448oyk1Clw5Ed1IDAsVAFCQGqw9QqJTzOPHy4atl878Pn7qlGq
         bvTkfeXxYDBnS8C25uhVEEER69oyrsCPMbqU+noISyOaYJpLJdfOlCEOZJB5BYMjWYae
         P6BxLL+l3F9/NCa6cnQaGn+YrqgASK0YtTBLGyGlP7OkaKZZtP284JHKAj/C24ITA3jv
         TPTnly193jxhC9OE1YULSUhXsf4vOKa+4Qie1p5HZcN/w3HDsPdCKz44Q+h0ChWnLL4O
         WXT7D3Qqetyi0InEEZHyDTfkmYiVcSbAulUY8K59Ek7x10ApqmdP2je/9oeYH6N561a3
         cJLw==
X-Forwarded-Encrypted: i=1; AL+hErHaP8irajSTLdva7A/TmQ0jkvZHgldRVMthLSo816n8PkR1HQcOt6cWYs4wC4jqjFje1vwpqXCmWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+U8lgZjrcZjC6G3PYudbUlLTzjuTtb7kXKibWprJp0y1VI6LD6
	OQfzGlaZXrSy399eCXdmWgh2BRiIix4EefZBZqx4BleYOuo0iTO1nMFj9ANUQPjLTkV6SDHHQuN
	HF+q/yLlhPq+EdGYJt8/wMt4dn3YfSjZevcdnv/6l0Q==
X-Gm-Gg: AZFdTZflQsaY/Z/ZNO+uV6a3Typ8/G8Q0IVd6rE9f5u2fbNReE4BayJ411fK0ra3sAP
	4VXzsmOomSfTG0Hy/97UbnUwWMdjIU3Fuoxt3OwaUgP5wZO2TytPIafni3c1eyvjQcKnt8ANwoT
	b+WFpvSXFDH9Y6gltTtpRPrLXshda+vbGI+9d6llXK1FxJDaSAK4U7HB2n29zrk01Sdkc4C0caG
	dLhc3WG606Q6pFvorwlKEfonUZHnoYEw+J+34LWeOHqVlqJKXn/CwOGo+VWTKUL4IryXngXlttR
	wryiJg7789F9vROZ9tpaVd8u7dcfKuWeXZta2XIRRvBQUizPnDKJJ2xpDSouPwg6+G/Temg6d6K
	33HwNmYqnKWwR/HKDmt3IXUkWo9maOB8U4bTSjyODI2anOXqmh4p2q+FdtUTfMhCwstDu
X-Received: by 2002:ac8:5752:0:b0:55e:30f2:2795 with SMTP id
 d75a77b69052e-55e38d765c6mr201639061cf.48.1796754997774; Tue, 08 Dec 2026
 10:36:37 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204010823.10596-1-pgovind2@uci.edu> <axZW3ovpIXECygX4@vireshk-B250M-D3H>
In-Reply-To: <axZW3ovpIXECygX4@vireshk-B250M-D3H>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Tue, 8 Dec 2026 10:36:26 -0800
X-Gm-Features: Aa3M54oEM6laVsydQsW6gRPZBIus0DO051o4bsDPzoETPx4qODq6JWU_iiG2xU0
Message-ID: <CAPPBnEY7QDUK=ZMAza4iqKNUMD=JatBxG-=z=C+4Zxb5pC3Mfw@mail.gmail.com>
Subject: Re: [PATCH v2] rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: rafael@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
	daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
	work@onurozkan.dev, nm@ti.com, sboyd@kernel.org, 
	zhongqiu.han@oss.qualcomm.com, linux-pm@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, ardalan@uci.edu, zhiyunq@cs.ucr.edu, 
	dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Sun, Dec 6, 2026 at 10:49=E2=80=AFPM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
>
> Can this be done in a separate patch ?

Sure, I will split these changes up in the v3 patch. Thanks.

Best regards,
Priya
