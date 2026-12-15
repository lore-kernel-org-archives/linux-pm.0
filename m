Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330461;
	b=4kLaDOTtYFdKvFRt+yEQtdwehAibTiC5nA8XZ3aE8xsO7wZ4Ggl/NNOfUwpE2k7gPK29
	 rqmz+4T9RQnNbpKDG63AKVbqJu5CAniDp1HD9MUe/LkeFHm9KQuXGZtg7OnBFVvBaNc0o
	 EV1byZFoitEUhkRiajKVFb15xbIIZ76pHVX2ffPbSMCsg1Y7+B7DjGJPqGe7IG781lZ+N
	 HpeYRitvVDLB1hLf8a0ymw/d0ARmhbvd97txbGPdWSlfrI8VfBmlDh+P39eXZ4JLU6VuM
	 Fx0ocCufP9FnOtoRBK61mAwOhi3v8nB/IDo32RVfHPM9v3bWzbTOfueb5lcuNbx9uLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=huMKzXyNiq4OC6Zl+klNCoTinxbUS7QKulriF2TS+bo=;
	b=OStzctlMXVI9UCqYXiS9uHK6W3RTLywQ9hQa+ZnFiDX0OwFdhtwrMy7GmoIfcALZQF2e
	 8r+JafiV2CSkzoUBp5JeRtH7r0evQ5QTHg6URjUT7sFoRXxihHqsVsE3NQ5Tk+rqZKxLK
	 fpMuhg5SEqWXCxsMnJAXfknump/l/PWlt1Z83vbM3W/uESmHtANa3oIjhfMgQrb5RuzAb
	 pk2xj1Qco62O1C6+rCFdAEcllsPZL19T0pEL/EOofmPVQZzEdM/g8KX1m303wPQ+FBsWs
	 hHpj+yXJTGAMdwPEmRjlWBYy+mZf5p09HiW5+gfDj7iOoFmSbdBHOpKPliXDDJLOrsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GHuv+/ik";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5F9606A31D;
	Tue, 15 Dec 2026 10:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHuv+/ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635001F00936;
	Tue, 15 Dec 2026 10:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330461;
	bh=huMKzXyNiq4OC6Zl+klNCoTinxbUS7QKulriF2TS+bo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GHuv+/ikZgsQk/uxLidwM7bFkSfXA6eEbEZBHFvCWqrK1cxP+9o6Vo4/4TeET4chT
	 9NkE//2IwXC19JYNappwDNOrwbaCOq6aI1FBXETbPXreFwyfcaFQ/EmPSMiluPwYAa
	 jbq+X3wPBx9KXXXTptbGvt9y62lRRMFbynjipMxdYry7NMcF7bMml12H3sAbgKmwEW
	 kS8Zv2kJashF6E7hLeI8aOJ2EhdwJ1mnKoS9QnOcTt3frOnWL9IPRF+X/yaYV4y1Sh
	 i7jIb/wG4dKDEL10M5HlZrkVLZ4wzkmrzMrztmsyKRS8GE9dz0PpvZOTw93yTzx1OB
	 kG1xhPnEvlGfg==
Date: Tue, 15 Dec 2026 10:27:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-pm@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
	Nicolas Schier <nsc@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>, 
	Thomas Renninger <trenn@suse.com>, Shuah Khan <shuah@kernel.org>, 
	"John B. Wyatt IV" <jwyatt@redhat.com>, John Kacur <jkacur@redhat.com>
Subject: Re: [PATCH v8 0/7] kbuild: significantly speed up kernel builds
Message-ID: <ayEUlzrTU_y_s8PA@gremlin>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <b73d3c30-d059-47b6-a282-4b007edae9aa@app.fastmail.com>
 <ayAOvkPr6bOMI4iA@gremlin>
 <20261214225413.GA1245957@ax162>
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
In-Reply-To: <20261214225413.GA1245957@ax162>

On Mon, Dec 14, 2026 at 03:54:13PM -0700, Nathan Chancellor wrote:
> On Mon, Dec 14, 2026 at 03:46:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Yeah sorry, there's a mismatch I think maybe in how mm typically does series
> > (respins resend everything) vs. perhaps what other subsystems do where a respin
> > might subtract already applied patches, + I'm rather used to the former.
>
> Yeah, in general, rebase series on kbuild-next-unstable or
> kbuild-for-next, which will flow into -next, as that is where I expect
> other people will generally be applying series. I think it is much
> easier for us to take incremental patches and squash them ourselves in
> git as we see fit than sub out a whole set of commits in our history
> wholesale, especially since there are times where we do want to see the
> incremental fixes with full justification if they were subtle problems.
>
> > In general I wanted to keep all of the 'not yet upstream' stuff in one series so
> > somebody without it could apply all of it in one go.
> >
> > If it makes people's lives easier, future revisions can just do the incremental
> > bits + I can say that in the cover letter? Nathan - what do you think?
>
> I think that would make our lives easier as maintainers and it is easy
> enough to tell people to pull one of the aforementioned branches before
> applying (if they don't just want to use -next directly) with a note in
> the cover letter.

Ack, will do for any future respins!

>
> --
> Cheers,
> Nathan

--
Cheers, Lorenzo
