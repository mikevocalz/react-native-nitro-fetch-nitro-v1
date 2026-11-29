import { Android, Apple, type HybridObject } from 'react-native-nitro-modules'

export interface TextDecodeOptions {
  stream?: boolean
}
export interface TextDecoderOptions {
  fatal?: boolean
  ignoreBOM?: boolean
}

@Apple({
  language: 'c++',
  implementation: {
    className: 'HybridTextDecoder',
    include: '"HybridTextDecoder.hpp"',
  },
})
@Android({
  language: 'c++',
  implementation: {
    className: 'HybridTextDecoder',
    include: '"HybridTextDecoder.hpp"',
  },
})
export declare class NitroTextDecoder extends HybridObject {
  readonly encoding: string
  readonly fatal: boolean
  readonly ignoreBOM: boolean
  decode(
    input?: ArrayBuffer,
    byteOffset?: number,
    byteLength?: number,
    options?: TextDecodeOptions
  ): string
}

@Apple({
  language: 'c++',
  implementation: {
    className: 'HybridTextEncoding',
    include: '"HybridTextEncoding.hpp"',
  },
})
@Android({
  language: 'c++',
  implementation: {
    className: 'HybridTextEncoding',
    include: '"HybridTextEncoding.hpp"',
  },
})
export declare class NitroTextEncoding extends HybridObject {
  constructor()
  createDecoder(label?: string, options?: TextDecoderOptions): NitroTextDecoder
}

export * from '#nitro/NitroTextDecoder'
export * from '#nitro/NitroTextEncoding'
