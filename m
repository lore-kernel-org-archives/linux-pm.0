Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280671;
	b=Vsni43CglZymBNg6h3CnWyvR/HCgPMX1+WZccXdayoCMFlJWmzPKQ4Lj1F6HxKVhVbiN
	 f2P/iC1AuLby1pBUi3SrFln2LTdjsBRqle5l7fM6FaVnmP/nWKOuUvzlY/u8ScKVNt6xz
	 ZZPoqjBP7bd1JSZKr57QQLpEox083aXijfeJgggYHP4zpjLjcTBZMF7mLIYMCjRt2q7vQ
	 6IeN9Kd6f4Y/ftbbu4QBoO7DI/GbK1u4KrYsiJRGhorzm8ABxTEThSs2yrfd5ON8p7hVK
	 VW17zdmicx2FpkUz6nLd/u3Cjz1UIXSodwvC7JP/DsffSEAKnm7w8lNVE5YQ5AY+9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KrSgAuoCvjzc3XYfZ5oEhBOl12PJIdFgL3Z46U4ycek=;
	b=VmMcEdv2zmQnRiKL4McnY59cjr0QSZSUAcNd8Nwe0YtNpT/u75QA8MnklNOE1RRRFGGV
	 xLJeiX7gUD4tBpFAur6Q2QV8ZiDtnbzYEN6pVFDI77b08I8RR8MQE2wkwnc1Pytwuh92J
	 kvP2yXIIoTZfCD7wR/SZc+poibLLPeWEimrJcbEGiklG3s/2QezQeoLm4wLOlLDqeQEck
	 nJ6j3U6hPSJVAfrIwGyUD9YSZsBcshXwg7hM8B7a/UVJpkNqkRVBzIl002TVUy42EEZOv
	 Mf+y/aNx9QecElKgShjnG7Krj9k5wXkXLDNYlGu2RufR/piqtCMX29OV9MnkEqOjcuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8A60IBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33CF606A31D;
	Mon, 14 Dec 2026 20:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8A60IBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093541F01568;
	Mon, 14 Dec 2026 20:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280670;
	bh=KrSgAuoCvjzc3XYfZ5oEhBOl12PJIdFgL3Z46U4ycek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C8A60IBVjtz0St3OFU3Kwnywd+dblEwWz13TMw59IxCmkIUiB3AJDozsclJJzlHHX
	 Jml9T1yRNK8eGuQ/pJk/pQJZOMZv2gDLTmWkaJe6mnDFioGoug3GXvk0YGajkv7q+g
	 +A87vyYNAR+9WHsBpES0eFPUE9mwOtl0T+DiZ0gwB8v7EyTyKgQvdULY1Uwm22Ijdi
	 fTxanEmMM5voTaIpmMx+gzqPGeMMt7/n9/eyemggLiYjxIG0mU2+uC1jBcTz2Q+uiz
	 d8bMod9UT9uXibIlom6AICk8I6cOSszPjxz2yem1FRLRPBJbv23q0s/TKZxbnKlPnQ
	 LO19XLnZnwmew==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Ben Cressey <ben@cressey.dev>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	kexec@lists.infradead.org,
	llvm@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Zhaoyang Huang <zhaoyang.huang@unisoc.com>,
	Jeson Gao <jeson.gao@unisoc.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] arm64: use typed entries into copied code for kCFI
Date: Mon, 14 Dec 2026 20:37:25 +0000
Message-ID: <179727125263.4171692.6889828823123459426.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111-arm64-kexec-nocfi-v2-0-ddf0c4aa326f@cressey.dev>
References: <20261111-arm64-kexec-nocfi-v2-0-ddf0c4aa326f@cressey.dev>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 11 Nov 2026 15:26:03 -0800, Ben Cressey wrote:
> An arm64 kernel built with CONFIG_CFI=y oopses after "Bye!" on every
> kexec that relocates the image. v1 [1] marked machine_kexec() __nocfi.
> This version types the copied relocation code instead, as Kees Cook
> suggested [2], and does the same for hibernate, as Mark Rutland asked
> [3], so that swsusp_arch_resume() loses its __nocfi. Only kexec faults
> today, and its fix does not depend on the hibernate patch. x86 follows
> as a separate patch.
> 
> [...]

Applied last patch to arm64 (for-next/stragglers), thanks!

[2/2] arm64: hibernate: use a typed entry to drop __nocfi
      https://git.kernel.org/arm64/c/4418fef96505

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
