Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633799;
	b=NM4m4vCXrnT1Bc932W8DTJkG8Mxm9nLEDEp9MV8BBLyHc4/hXpnOGaEdlxs4QhSnk622
	 XqcuQSN8hUYAVYORT9wbsNLeBlzMhS/xMqpB2bjEp23yVE5gqm2NDqeeP/K9IVHZDpU/w
	 QH4g8XCK6lZ4A+GXpFHfSiu1bjwJf4nPcjJcN0IWucT7oMnbtBZfOnJUSB7erYh5ovNq8
	 IGAePXN+r3AYEGWfHinqMpCYxqA30tp3TBWHE8o8v5EUA71jAYpSJh0BlmOXf/bh1gnfT
	 yFipp9a/O/VhVDibjuU6VysqUVymzAZBeuDVeVAle6NRUyK5aAqGEo0pxPf5dezKzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PT3wcYgan96jWglDxA9sZFSSYrb1ldUEIRr/nPwBfjk=;
	b=H+EYS7ynUJLvUE9kPSsG1fhaUsAdm+gtHSWqu6z7EhAy2DeIM3jblELo0QLQ4MPmk3dS
	 ox4pkraBqZXbY/JQkjjtF93PPFLLqORrxI0i31vQIeX1/ZSfMhPE3oTPK+1HdltLetyUA
	 lnUYCBLm4eE+lYCTvL6tVgQVVTotm70Re/bl1hR9olrcTm83UcwFCsIuT8X8exJjJ1jq+
	 yRqFAUiEfeM1AsgMZmjzruj/FNLvZ+RbIg5LmHcyDgSubiyiRGFsWiv4C4Z99zfqzH2OW
	 JFc/xbep3pjhFH+yU5Dmft4tL/pllsul7ay8/7RfIEw+W1nVMbAh+NmzO5AJjRFri6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NHWJjMNm;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5EF606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 08:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NHWJjMNm
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so7454013c88.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 00:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796633798; x=1797238598; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PT3wcYgan96jWglDxA9sZFSSYrb1ldUEIRr/nPwBfjk=;
        b=NHWJjMNmsERor/o8IX5aO/C8Y62emKbFAQX3QYShcsEZvU08rWCMqCZnEjz1ptVF0R
         Vv4cQ6qU8EsdnT/HCnQhtixMoVZSNd4a1tuihbrVD7mJMWZ5N2QYC4oPs8obKYfszQr1
         y89S4ildZXzcTjtYSlsxx7p5BYhOUlfiE9XnJzvKG6nU90w3biQMHYjsqWKXebE+Oekf
         yW2IgoVpFMe+YGdNcMNozFr7pKGoGU+HICEKr4NOcvANdK/P+Pf/wiqy0di/QHmlMvmZ
         34Km7A1CUJoW8kSN0tEsw6ncnMPS3q4qdbQ3FBK9ZUJZxTCa5Bp6YrF5zUP2T6Y4TUuS
         bl6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633798; x=1797238598;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PT3wcYgan96jWglDxA9sZFSSYrb1ldUEIRr/nPwBfjk=;
        b=guDt8bq9Eov2Xhmk4rLX1EaT3EwMjRiD8j3WQtmOKXdyge0Oo9UwJCwTc5uCVOtO4J
         BF6nqQDm7Pxa29b3dQFx/YO7Nhdpe/L3fXSbcHNcRO9mTDoJtlQuat3mMdWcxdpzZtuU
         HncLlIzaCxl+dXC9XdMWOesPwPevHby+wFikiBqo0i1d1t58m3cV/gXU33DrjqBNdYWT
         BCiAP/Tc54KrTKvqN6BvZ+bL2tu+R9OnXHbcVaVC0BhjIk1pueenVUWnTPY0cfCV3D84
         ShT1IDd196NsVODfGZyaetSoH8AqtxxLGKVnnv1ylwrr/lLYr46qOYOSGz74SiKCjSe7
         Vk9g==
X-Forwarded-Encrypted: i=1; AL+hErFN0HGpCAGHvnTDr1IFmnA+JCZ5hHMReuDRVI5egcxnlJd/C4TJwC3xMUttCHjb0U1RjrNzPd+Mjg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0cVJ1A782n8jG9RlX0kTut2WT88mHWtOzGP0d7E01Jc+97xBX
	HE/WnXHnUprPlNpNe5NV700RWsK2/fB9nrbzq95yFIQyOmVEUV43e51+v/g68ITbwGQ=
X-Gm-Gg: AZFdTZc2RaVz5i9/WBWo87FKCsFGK3685c1nIc11Y3Ijzio/FQoM8vsZuah/SiphJAF
	Cjo4xMRyDgB/SVSXnzRYa0cQop/bCzV7mNYbUZO68KoS1u6eZoRza6+7JvRR938M9Cy+2+7HsXP
	qQoqW7d50ZMfEPoklOT1nldhQ3SHVP8jlBCh9n/jqI/HWgjvZY9tsSFx856/4BEMSIV9GhOlxlE
	6V0UM9ImlfX2Vn1jPsR6o117H125T92R2B/1eN0Shl+S/t1Fx9MUnkdSWrb16mq/Z67gUPjlHNu
	ED90j52SEID+Ht6WM0hKhpgiO9tz7bmr7tAFZq6CM+y5XdxQupPmTepxAAbIhVBBAiYfts2zD7U
	5kcH1jaoI8eyN4byMMfGEF1NACVZfpZoA3YOS4iwmOZKRflUXPOCGVTp16L5pu8tLIOkbDswuz2
	88YZDCsvw6xOPACxv2IBkirKzpqCHLqldsRazgKNhUHKQxZYthaoJ/pJqpJz5mry8otir3pPtoB
	p5g5L7k/YjP/jUHtE3gDQw8YNG4uhPh+ib1rF7+QZQ/ur3uCcj/GNgdsy/HDrITV8J67sS+FzjB
	aJccdftncJuFLu8mjtKdDuULFLlZDwNle7RqYMtsMwsBaOvR9w==
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5d70f9515mr9612388c88.20.1796633797555;
        Mon, 07 Dec 2026 00:56:37 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm38445350c88.0.2026.12.07.00.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:56:36 -0800 (PST)
Date: Mon, 7 Dec 2026 14:26:34 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Maurice Hieronymus <mhi@mailbox.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: opp: Handle NULL OPP in `config_clks` callback
Message-ID: <axZ0wgQrys_0Bo1R@vireshk-B250M-D3H>
References: <20261206-opp-config-clks-null-v1-1-69caa93a29d6@mailbox.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-opp-config-clks-null-v1-1-69caa93a29d6@mailbox.org>

On 06-12-26, 18:49, Maurice Hieronymus wrote:
> `dev_pm_opp_set_rate()` calls `config_clks()` with a NULL OPP and a
> pointer to the target frequency if the OPP table has no available OPPs.
> The Rust trampoline assumes the OPP is always valid and creates a `&OPP`
> from it, which is undefined behavior for a NULL pointer.
> 
> A driver implementing `ConfigOps::config_clks()` hits this from safe
> code by calling `Table::set_rate()` before OPPs are added. No in-tree
> driver implements it yet.
> 
> Pass the OPP as `Option<&OPP>` and the target frequency as
> `Option<Hertz>`, matching the C contract that at least one of them is
> provided.
> 
> Fixes: ce32e2d47ce6 ("rust: opp: Add abstractions for the configuration options")
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
> ---
>  rust/kernel/opp.rs | 27 +++++++++++++++++++++++----
>  1 file changed, 23 insertions(+), 4 deletions(-)

Applied. Thanks.

-- 
viresh
